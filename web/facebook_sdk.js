window.fbAsyncInit = function() {
  FB.init({
    appId: '477326091572855',
    xfbml: true,
    version: 'v13.0'
  });
};

function logEvent(eventName, parameters) {
  FB.logEvent(eventName, parameters);
}