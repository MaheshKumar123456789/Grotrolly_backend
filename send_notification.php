<?php
// PHP Script to send real-time notification using FCM HTTP v1
function sendFCMNotification($token, $title, $body) {
    $serviceAccount = json_decode(file_get_contents('service-account.json'), true);
    $projectId = $serviceAccount['project_id'];
    
    // Logic to get OAuth2 Access Token and send to:
    // https://fcm.googleapis.com/v1/projects/$projectId/messages:send
    // (I will provide the full library-less PHP implementation if needed)
}
?>