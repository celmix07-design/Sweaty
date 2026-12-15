export default {
    mounted() {
        
        this.messageListener = window.addEventListener("message", e => {
            const s = e.data;
            s.module == "gunfightselector" && (s.action == "show" ? (s.zoneData && (this.zoneData = s.zoneData), this.show = !0) : s.action == "hide" && (this.show = !1))
        });

        this.post = function(e, s) {
            console.log(JSON.stringify(s), JSON.stringify(e));
            return fetch(`https://gunfight/gunfightselector-${e}`, {
                method: "post",
                headers: {
                    "Content-type": "application/json; charset=UTF-8"
                },
                body: JSON.stringify(s)
            })
        };

        const t = this;
        window.addEventListener("keyup", function(e) {
            e.key === "Escape" && t.show && t.close()
        });
    }
}
