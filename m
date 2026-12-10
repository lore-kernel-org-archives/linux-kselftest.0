Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906086;
	b=WhJ/MW8fm0Ue3DO80RDU019qEljl1jQKbZTgbyoYy4Nm4MEKmuyFRQComzYgf/MZT1uv
	 0FFfmPfZthGjPYDwR9Dt52ifOL2KkU2ZhpDOKMGfGKMQNdUJn4xnCIl+LVgQC/HldhszD
	 vuIqtkOENKrfSgaF8vX4WYAuIZkgBWDed/DN1Gxao6tZc4XuLaj65o6dLQag3Vs1Twbv1
	 WCkwzYceNiKEdKTHQJd6t2Q4ebfDfIy9jP1EgAe+WnsLFDxTuaT1ODuK7775iOEd2jHRy
	 i/b7b5vcuN1tNg9qJsv3sYajnm8Rxdmm6DTVWQ1vlfMKAWow1DRvmaSgl6sxautjySQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YJly5nuHoehIX2ktUz54lir/LGQP6vzB7Ejs3eDKQdY=;
	b=WfjVoNklCk+Evf1eDH5C9aJSXkfG57wltzeYqZSuz/shqrnDiYoCHGxp42qyzZJsgl9I
	 xm+3Tz+04OujCfUoGBZCxH1uwywGALXi1cZjieAxYVKeLsplqF9oKmKE43dJ6xSoHy1OO
	 jAur+wOi1LggQoMWCt3iB0mtQsiTWOYHw93sn/KLGfhy6tqIzyK0iH5RA0WrP/d21X6R1
	 R7zv2jqOFO3fiBRAXGxYn9nwbmjsEWaqLk4B4ouBaMRyIc2AClzox1u/wAVBAEoDeuUSm
	 92B3NUlruCYjHPw8LIIGahC6ZTwYefnLMNd32Ll0xFzpFUaO8hFQMG76PMCfx4Aibhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T4Hv/gUc";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D4B606A327
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 12:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D4B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4Hv/gUc
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04bea9a93so5681145ad.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 04:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906085; x=1797510885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJly5nuHoehIX2ktUz54lir/LGQP6vzB7Ejs3eDKQdY=;
        b=T4Hv/gUcD6t7kjqA5IJvA3RG00RGyzJY8+mJIvDNRUu2Ug8NAhVhcXLYDzi5sm2oGi
         BKzmXBEQHmPUP7Ez2KMDc+kAMm/QVpus9zGRtF52Vc0LW7jC/vcX3mYMhGUsr4D64J6x
         x3uBxHxk+Y/0bXqaEC8Ko4TB3U+59QfhYXTmIhysL7erMRlu6NAVxHbGldxKYWfflWzT
         vj4WEZ1WBhdu/H9rHMZReRKUfyzVnilP1LhiuZYBTAb4gPPeDfKBHgZf7XCULOpTtuhb
         HpY1wCCmBMNuhp89AodOp0nSlegWy8T9R4oo1ijdBh64JHYxCW+4WZrHATMWWp20swgy
         Tk8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906085; x=1797510885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJly5nuHoehIX2ktUz54lir/LGQP6vzB7Ejs3eDKQdY=;
        b=DTIYIstJ5ZH/LLc5Zv2zZzSwHw6XX6hxJM/EZKhGgov3Raruo38oJlsQB5YQcVEmyx
         eJ2Jv+GNX49PE0WZjxRvJWtL77r54Xcr384MzYJpjVq1h/kCqapa0M0WPvmN7IbpSyKt
         JwP2xm9sYH3K0j4KHiQFhHYwdhKf7WzKrnc9u2GwAY26yiwRWJ4cngWLVv4YVNGfFdeO
         B0p1o/dPPQLP5kj4JsQkoMKjQjUrgy85153mfxKJCEA+8sQCVyb5dze3I/6x+g6wzfMT
         vvzRyTJwEj87+sI6mvLMmuhsI/uLq5Fk1xhNTBFh3iMg1ifQFye255YCjTq5+zhrHpca
         KCvg==
X-Forwarded-Encrypted: i=1; AL+hErERow/LBapZcUVR0X5mFoprFa9lbVci7jGT26YJJlxYPX1Qbhf9Ebr9P24awVUBGitlPO/LAfxbwk27RCvEM9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaMlVBgqdYV/4XbAc/nEACi9O0M2KgyUkpxJM2xClim8+pG9ll
	mszMccb5ngTUzyze8HkMmvr826jnenA59mc5I60nhjxi9NOwKREN9WjA
X-Gm-Gg: AZFdTZdk3HvQFRlTGiL00Yb1a5a/5mTnae5iWCV6DP9GL9lex+5DGV9oCwzav3jfSw1
	ndvNPdVWWcwV3c9SOz8YEiv0ZkY12BsQPUj6bJRN5mK1NpNhfbnZZYxkumG1qUNUwh5l34g+EDj
	Fta1kgAnsdgVTx9u2miCMGVmTGBQbfUKPn4GklJAYYnLH0rpR4xyIvWzBh1p/7Lty+Qz+dfvG+E
	6pgETQyYOaUqqhoTj4+sZNq2UAX2+vmrA2uMViSqwWKMshTWHgnkSbvmuskADSGxAqwyFzbnzEN
	yaWjMHCn/sPHfcIyUVLwAH/t3RBRBTPgVBCCRtkzgD8PccmAhN93y8o5K+EgcXCbJ7EzkJI5Bqh
	SIy+ArIuWyqbthcjaH7pPibSRXGVYHISqQRrZtSrHH3vTj/gryPLyj2kMBXanZfM9NT9ftbibjD
	OoKSTNk5F8B6BfTIlKnz7eb+pUo+ErZ0lRlz88FHXJ4ihoAxaCEahAQjrVOag3dW9d5yj9x/T5c
	BbSi6L+AQ3TzzpQ0uVT0dxflUMcXhwI/y3W1O7bF1v0MgKj7JGxFeCnFRD7QLgQlwKOlPmsnEnt
	/xOEBmdotoBPprmdy3OdFuyU3Adf
X-Received: by 2002:a17:903:1ac3:b0:2ea:41ad:e310 with SMTP id d9443c01a7336-2f42c53b6ffmr66467485ad.46.1796906085041;
        Thu, 10 Dec 2026 04:34:45 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b585bsm39257835ad.22.2026.12.10.04.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:44 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [RFC net-next 2/3] net: stmmac: add a generic cross-timestamp fallback for PHC mmap
Date: Thu, 10 Dec 2026 20:34:20 +0800
Message-Id: <20261210123421.2340826-3-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When the platform glue does not provide a cross-timestamp callback,
stmmac exposes none and the PHC shared-memory page cannot be refreshed.
Add a generic software fallback that samples the PHC (STSR/STNSR) and
the monotonic system counter together via ktime_get_snapshot_id(),
averaging two counter reads around the PHC read, so it works on any
architecture.  The shared-memory mmap is then opted into per-platform
via the STMMAC_FLAG_PTP_MMAP flag; the PTP core validates the system
counter before publishing the page.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
---
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  | 74 ++++++++++++++++++-
 include/linux/stmmac.h                        |  1 +
 2 files changed, 72 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
index 062fd26eded5..147825c30f9c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
@@ -11,6 +11,9 @@
 #include "stmmac_est.h"
 #include "stmmac_ptp.h"
 
+#include <linux/timekeeping.h>
+#include <linux/phc_mmap.h>
+
 #define PTP_SAFE_TIME_OFFSET_NS	500000
 
 /**
@@ -247,6 +250,51 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
 	return ret;
 }
 
+/**
+ * stmmac_crosststamp - read PHC and system counter simultaneously
+ * @device: current device (PHC) time, filled on return
+ * @system: system counter value read synchronously
+ * @ctx: context (struct stmmac_priv *)
+ *
+ * Samples the PHC (STSR/STNSR) and the system monotonic clocksource counter
+ * together, averaging two counter reads around the PHC read so the returned
+ * counter value is aligned with the PHC sample instant.  Uses the generic
+ * ktime_get_snapshot_id() so it works on any architecture.
+ */
+static int stmmac_crosststamp(ktime_t *device,
+			      struct system_counterval_t *system,
+			      void *ctx)
+{
+	struct stmmac_priv *priv = (struct stmmac_priv *)ctx;
+	struct system_time_snapshot snap_before, snap_after;
+	unsigned long flags;
+	u64 ns = 0;
+
+	/* The refresh timer stays armed across suspend, but the PTP block
+	 * is unclocked once the device is detached; bail out instead of
+	 * reading gated registers.
+	 */
+	if (!netif_device_present(priv->dev))
+		return -ENODEV;
+
+	read_lock_irqsave(&priv->ptp_lock, flags);
+	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap_before);
+	stmmac_get_systime(priv, priv->ptpaddr, &ns, NULL);
+	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap_after);
+	read_unlock_irqrestore(&priv->ptp_lock, flags);
+
+	if (!snap_before.valid || !snap_after.valid)
+		return -ENODEV;
+
+	*device = ns_to_ktime(ns);
+	system->cycles = snap_before.cycles +
+			 (snap_after.cycles - snap_before.cycles) / 2;
+	system->cs_id = snap_before.cs_id;
+	system->use_nsecs = false;
+
+	return 0;
+}
+
 /**
  * stmmac_get_syncdevicetime
  * @device: current device time
@@ -269,9 +317,19 @@ static int stmmac_getcrosststamp(struct ptp_clock_info *ptp,
 {
 	struct stmmac_priv *priv =
 		container_of(ptp, struct stmmac_priv, ptp_clock_ops);
+	struct system_time_snapshot snap;
+
+	/* A snapshot taken before the device read serves as the history
+	 * reference for interpolation.  It must be taken with the clock the
+	 * caller requested (xtstamp->clock_id), otherwise the framework
+	 * would interpolate the requested clock against a monotonic value.
+	 */
+	ktime_get_snapshot_id(xtstamp->clock_id, &snap);
+	if (!snap.valid)
+		return -ENODEV;
 
 	return get_device_system_crosststamp(stmmac_get_syncdevicetime,
-					     priv, NULL, xtstamp);
+					     priv, &snap, xtstamp);
 }
 
 /* structure describing a PTP hardware clock */
@@ -346,8 +404,18 @@ void stmmac_ptp_register(struct stmmac_priv *priv)
 	if (priv->plat->ptp_max_adj)
 		priv->ptp_clock_ops.max_adj = priv->plat->ptp_max_adj;
 
-	if (priv->plat->crosststamp)
-		priv->ptp_clock_ops.getcrosststamp = stmmac_getcrosststamp;
+	/* Fall back to a softirq-safe software cross-timestamp when the glue
+	 * does not provide one.
+	 */
+	if (!priv->plat->crosststamp)
+		priv->plat->crosststamp = stmmac_crosststamp;
+	priv->ptp_clock_ops.getcrosststamp = stmmac_getcrosststamp;
+
+	/* The shared-memory mmap is an explicit platform opt-in; the PTP core
+	 * decides whether the system counter can back it.
+	 */
+	if (priv->plat->flags & STMMAC_FLAG_PTP_MMAP)
+		priv->ptp_clock_ops.has_mmap = true;
 
 	mutex_init(&priv->aux_ts_lock);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..d08332e28eab 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -211,6 +211,7 @@ enum dwmac_core_type {
 #define STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY	BIT(14)
 #define STMMAC_FLAG_KEEP_PREAMBLE_BEFORE_SFD	BIT(15)
 #define STMMAC_FLAG_SERDES_SUPPORTS_2500M	BIT(16)
+#define STMMAC_FLAG_PTP_MMAP			BIT(17)
 
 struct mac_device_info;
 
-- 
2.34.1

