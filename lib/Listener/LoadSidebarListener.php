<?php
namespace OCA\Metadata\Listener;

use OCA\Metadata\AppInfo\Application;
use OCA\Files\Event\LoadSidebar;
use OCP\AppFramework\Http\EmptyContentSecurityPolicy;
use OCP\EventDispatcher\Event;
use OCP\EventDispatcher\IEventListener;
use OCP\Security\IContentSecurityPolicyManager;
use OCP\Util;

class LoadSidebarListener implements IEventListener {
	public function handle(Event $event): void {
		if ($event instanceof LoadSidebar) {
			Util::addScript(Application::APP_ID, 'metadata-main');

			$policy = new EmptyContentSecurityPolicy();
			$policy->addAllowedConnectDomain('https://nominatim.openstreetmap.org/');
			$policy->addAllowedFrameDomain('https://www.openstreetmap.org/');
			\OC::$server->query(IContentSecurityPolicyManager::class)->addDefaultPolicy($policy);
		}
	}
}
