Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802901;
	b=Hksl+k6mC2ahhHd/cBeO/EFuLrDXt8/3PWuYWSN6fDQ+0D0yPjaIZLT+r0Evg3kCf1GW
	 xM1g/pSHUGQ8CdOgG9onQm3HF7wp7kuYq2PH+kWq2uumXxVGTJFQ2h6/eGT1NWoqp7Vd5
	 bWg4D0fgEir4G+ydutc4TUHLP4xrQKiDTLYYCqYSUG/nuZVQP+z8qY9x6ZczdmR9xb61+
	 1y+nvjiU4oSiunue8dBqDd+3p38Kz2olnHKciV/R5NVDHBC2+6Yr42N4FFCQPLrP/bxR0
	 RBcamcQ6yV3KpE4oGnyaR2Q9d1lOpHFyaoI4KPObFJgOrUkbklMJkxkVT8OQYQIpr8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
	b=VtpyfOzylBAQRsXqXxkSG9IHM5uXIoa+zir19EG5xxCAqHPifzGEHaSN3arcuS2dCbPd
	 F2gKFwCaGlWUPyrEUCfWNpu5VLo64FQRZOY573U8HYn8K1Hg9sAlA9kTrQkqyaYzlkW1S
	 JeD9tb3t2PYUXtAwl7SxpgslMkZXzoaTRUNejAd44eB16Hy2V0onEg1lOGxnjbhBNSDtR
	 /9EopIPPxzxZhmJOtcXo1RTapc7+BP38Q5qEz4zXix/sl8MAnzzVRoh8CTR+lu96GNCjt
	 ginXLCNo/4YxHCJG+6zKGYDgEbvmAhhj8Aln02tRZWYSIrdFgyZDTB9mYW3ofhmiSjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Vk22P4sP;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F1F606A689
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 21:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F1F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Vk22P4sP
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so37040305e9.3
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 13:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802899; x=1798407699; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
        b=Vk22P4sPXH9zngxBBZTbIJadW3b4nskr+bqRSmYSB0YKYus2aPDRLZex4TypTMNdQO
         I8ZON6WbhsKsxR3/PpCFWcMmTwVA/Xl1XpGGmzC7bSmrtSK1dzmKmzSHUmu1cZ5+qNhk
         buQeuy2DToBhkZJvxMaHLkMIGzlbK7ddog/kY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802899; x=1798407699;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
        b=YaYK0gBwkAzYx3W6+VpwEHetS+pkZ7mtwQS7fgevj19CaF3qKt5Ji+jVTYHnD/LE07
         1vooSYsaFlzkkPBV0hiNFoLbkJYXXVArOpPhgt+kH+pEKRebv8e0dbVBiGSmod6vBnkN
         LoNNGaQoHqBx89RHwpq/MF2pFQQBto4csM1D6StMfWuBcd4WLh7elNbv6Lj8K6MgLQKZ
         7sHiqxZQYONoyVXsZbQLRBZ02gzruuprc+5U9QXYIDoQZZXibPEcfmXU4uA8z1MxplQN
         B5NULlwb/u260YTrD8z0xoDrtgEnGdSU7w54ZJNr+nKwyiAcA1yplFCfS4lwfxdp7Lv2
         Pz7g==
X-Forwarded-Encrypted: i=1; AL+hErFm3XgZ6huEaUUOh2BWVEozifUmrhrsjo6cNPT3wBCCc+wutBquYfRGfWK/3PCmBqOrB+Igd7x6k3q/87G/wH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKVoWu+vd6rTBNMe/jCNcMmtQvlPB7ew8FH3RlCLfhr5s+OtRW
	tUe0WTDkU8iG6f0zfPtnGtvjWNwTXvcjp3BqcTKO0QFeiM1HohkS8FNpAItrLu1rWjk=
X-Gm-Gg: AZFdTZdIEvEtZy13AVBlEeuswZZITRT5YIqthDeXOZ34lUQiudOxz6i6c9B5ii1hKF8
	HjkA/5o5G9HswELTMUYwMy8yibv9kzotgIU9d+keDZQsq2Hifd4yrl/3jcxQTadFJdL8sN0BMMR
	L1iCiSXBr2tFP0Ijg/3A8p5spWd01b+Ix7X1YtPIdvNwiChGuZmKkvMDOEPz2gUw80HbK3qtyQi
	jeEJyWS7pqi92Rdcurpa2ysepTf51B3QFj2LFn6ZgXoWaRjhoGoEpiLyRlNOhXzRBgaXW6G+Chl
	5RsKLSXI9/oiHk8rrGSm+0sDqlIu1+YiXsSn8y6FXMHpzpfW+9ClHwjnyzdu2Tcz5owr4WoP0l0
	Lq8VQELi3e1atBiv90fnCWwdRS8qT46KxZWWsgbu8PiAWKhKz4eBSHIt+zxHt5x9BLlkudl2j6K
	m6DPuIyLACmDpqW2ACPoqe0uLHZMBK1Z8JgNWEyVLpA2msimkA0HhiS1x9DtoKeLUs17gxme5gD
	xJJYSfxqGWC4SxMvVH25bZi9Vv96swLmvAEozqoV2/tIYD20PYOwYoJdPC8GJEUNaEYPREqSle4
	1ANEO4cnjEUOkMYrOgUyN6PDrOpDomRxpEy2Zya+RtH4dqUnnC7Aihv4g79Xyzkr8MRdJcdswqN
	B1i9pAVn66wccF8B0eAq6dLlF9XrIbtRGSV/8d1uCacQZfX6BzD0ee1tYicCFqY8Np/erBGXGGj
	vp+8b1o904aZpMnn5z4ZFRwe57qRj4qJl3dwaoO8a+gUwjd6m1tsdbor9amMKBkBa6KDCJ7EQsk
	u0OSpVBfp9Im7RhkPv6Qav2YL6nz4tFc8dOZS9GVUGHIMcbKgwrul/jKHmSKF0P
X-Received: by 2002:a05:600c:6612:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdb28ca2fcmr82319675e9.22.1797802899040;
        Sun, 20 Dec 2026 13:41:39 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm6428608f8f.12.2026.12.20.13.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:37 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:35 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 7/8] liveupdate: expose the sequence number for
 consecutive live updates
Message-ID: <123b51b4c40cba184ce3a33c5ed30d090bb7df09.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Export LUO's live update sequence number, so that fleet monitoring can
compare hosts on their first live update with hosts that have been
through several.

We want this because some bugs, like memory corruption, may only show up
after several live updates in a row.

LUO already logs the number when it boots after a live update, but our
collector can't rely on kernel logs from every host. Add it as
incoming/liveupdate_num, next to the incoming state.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst        | 2 ++
 kernel/liveupdate/luo_core.c                      | 5 +++++
 kernel/liveupdate/luo_internal.h                  | 2 ++
 kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
 5 files changed, 26 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 886e8a8e155c..938a90e634f9 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -24,6 +24,15 @@ Description:	read only
 		the underlying KHO handover.
 Users:		system monitoring
 
+What:		/sys/kernel/liveupdate/incoming/liveupdate_num
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		LUO sequence number passed by the previous kernel. Reads 0
+		if no LUO state was handed over, 1 after the first live
+		update in a sequence, and increments with each update.
+Users:		system monitoring
+
 What:		/sys/kernel/liveupdate/incoming/sessions/count
 What:		/sys/kernel/liveupdate/incoming/files/count
 Date:		Dec 2026
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index d9d7b5f9a39b..1093406743d5 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -50,6 +50,8 @@ Monitoring
 
 ``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
 and file retrievals without opening ``/dev/liveupdate``.
+``incoming/liveupdate_num`` gives the LUO sequence number for the current
+boot.
 See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
 
 See Also
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 3519ee3fa201..bd1a7793e86c 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -207,6 +207,11 @@ static int __init luo_late_startup(void)
 }
 late_initcall(luo_late_startup);
 
+u64 luo_liveupdate_num(void)
+{
+	return luo_global.liveupdate_num;
+}
+
 /* Public Functions */
 
 /**
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 41bc1a312d8e..53a65adca8eb 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -117,6 +117,8 @@ struct luo_incoming_stats {
 
 extern struct luo_incoming_stats luo_incoming_stats;
 
+u64 luo_liveupdate_num(void);
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index e64c9993d8cc..427899dfeb70 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -23,8 +23,16 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 }
 static struct kobj_attribute state_attr = __ATTR_RO(state);
 
+static ssize_t liveupdate_num_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_liveupdate_num());
+}
+static struct kobj_attribute liveupdate_num_attr = __ATTR_RO(liveupdate_num);
+
 static struct attribute *incoming_attrs[] = {
 	&state_attr.attr,
+	&liveupdate_num_attr.attr,
 	NULL
 };
 
-- 
2.56.1

