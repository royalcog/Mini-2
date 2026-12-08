t++;
if (t >= hold + fade) {
    global.cutscene_lock = false;
    instance_destroy();
}