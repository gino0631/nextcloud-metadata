<?php
namespace OCA\Metadata\Listener;

use OCA\Metadata\AppInfo\Application;
use OCA\Files\Event\LoadSidebar;
use OCP\EventDispatcher\Event;
use OCP\EventDispatcher\IEventListener;
use OCP\Util;

class LoadSidebarListener implements IEventListener {
	public function handle(Event $event): void {
		if ($event instanceof LoadSidebar) {
			Util::addScript(Application::APP_ID, 'metadata-main');
		}
	}
}
