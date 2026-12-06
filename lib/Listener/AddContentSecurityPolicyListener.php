<?php
namespace OCA\Metadata\Listener;

use OCP\AppFramework\Http\EmptyContentSecurityPolicy;
use OCP\EventDispatcher\Event;
use OCP\EventDispatcher\IEventListener;
use OCP\Security\CSP\AddContentSecurityPolicyEvent;

class AddContentSecurityPolicyListener implements IEventListener {
	public function handle(Event $event): void {
		if ($event instanceof AddContentSecurityPolicyEvent) {
			$policy = new EmptyContentSecurityPolicy();
			$policy->addAllowedConnectDomain('https://nominatim.openstreetmap.org/');
			$policy->addAllowedFrameDomain('https://www.openstreetmap.org/');

			$event->addPolicy($policy);
		}
	}
}
