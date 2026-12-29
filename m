Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561264;
	b=FxpuNqLBgxebz7Gwnn+0SBWMInd1cqFxFlaSQWRQB71SKkKEMFVxqIHJtN8tb4kzJKHA
	 mmoEjDIDg4O1eSTKX9QoZL+CphIP/qJtwjVd2hP3Oqo9xPMLMbe4CF/MY8BVJg5r/YMpw
	 c/Gn9pMAo8NXZKnc4I3vkcTmK3OpD+gQmnoPdmxPquVXxFSeMHA5ZccS8eHdmXyDfchxk
	 Vr20UvajjH5jH1lJL1HNGr/tSerHVOZy6SwD9+f8pOYLxsniNYus+n12+O/jXvjX6QQY/
	 9CvsShNMqverEVOoQY4EP2b+eXscECP9RdBL5wLK6DSBanDnXsRBzGKAVlaboAsQYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
	b=VjdRGGPZqU50oYQGT2m7U4XGVSml9RVgzrVksJA8KkhzW+MGEtkuhX+zXMds22PUDzfF
	 KSSo4X1aWv3d5B9VXgzzFbEgDcrD9K2+zCFHJCXZLVfjr93UTI0EP9a5u+df0RtQaiW8I
	 OOazMkKIFCRjTIa8t5PNjyTEVizErv+ZZlOu1pUMGkk1vz1xqparmD7IROeiviPcNH8pQ
	 PPCHZ6JRULDk03nAheNj7k4kprKGGdLswOquY5UhmKGTyAVGO5H5W0UjOgwvw1NYOfc+H
	 v/RK84ajg90ISyoyTuYGkI85Xg7CsgThToEf8JcGWLpgVQRI+YpavaPqvnjWleU8XOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fMxfQdmx;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAD5606D650
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 16:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CAD5606D650
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fMxfQdmx
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso59824325e9.0
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 08:21:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561262; x=1799166062; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
        b=fMxfQdmx48Ibktm9easWEm1wVPQakrDPKvrryi1Ihh0geSF5GyD29VRXr9lLsZbWIH
         KV0EcuUWoksGotP5sHyfVCSW7oWZgslv5exHJxwfqRT1XS2AUKjh+av8AqBP3TlInsCj
         XQRqOQXnaI1q22shgQKomghqMc8QULajyyAQQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561262; x=1799166062;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
        b=Nx2nnsRQKNu4glLvFw/lDomUU77SRxc5TKtxDieTdj1CL73e+O4HFpV+u4dkLynyPw
         xMr+PCRQafshVpZla8/CbVPW1Kdqbvv5BOYIOXnr1HZ+Hf5w4G5cxuTAKC54G/uH037X
         zhjO+lraDx8H0HZvkmO4vFfjrKK3/jKx+x502vaUBLVnLQngvE+uyJjvT1xqa6s84VBi
         t4irPgtDbAFtZoFnlW/3p7x+qOswdE7isL5R+/e7FObK4A4bAE9gyi5qqQ+o0az1Lrwi
         fpoXJd8oNzpmQt7j//Wbsa6NjoPcxqdwFMmse0jPmB3rBZrAe7M9tIzOCTGombhCYGRX
         xypw==
X-Forwarded-Encrypted: i=1; AL+hErFwM+8Dj3ixk846QISsOvMtDK7gEfxaK+AazW1D7R2yOHeASBsxXwCehdbJGeTnY8Mrf8CvoWDPxxA33ljit4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1L90EwPkCF8E3w78LeEdkXFwZv6dgFip3PHYjvjcOR5ID5Ozj
	/JpYKN/3FW7iRc6I6AI2m6p5BGKeyQ3QW+XFl0SKzYyOmQNnhUBvbqRELwct3FDvugs=
X-Gm-Gg: AZFdTZc5SbNeAOO1e1yN/ByYOYMoVpZCuhRLpsRqaPcWTrpvWutl3rs75TLFy3PpQXf
	RRED6wdIMy65avuxlc4dEAvARJCpPHTM0+fhvUg+rj/glUihmuEyKuddc8PosbAdzqhIXrWRVlP
	C60umtgPsiHc4maKvfvZC4mFbjPtrRMFHirJHHLLdfE19FbpQGoVeLd8aN4BZq8WJbwS0VqGcBa
	VLFi4oA5nmcxiWuFe5Z3UFZIl1HYANI1BpSnAAlrasir3wYDCYDyqJ3WuCzbPtE+3bgT8B8m2qC
	F7LTKvCYZ7gsU1eIs0s2+RRs7MLjSbhhV2RH14kh9qt0BK3iyyNGgHaTZFd+XRpauhutKp1zFRr
	Bf1w4ql516NHl2wvjOrASKLQFPbwWLgNAAprw45wlMI5RRp++Q89rAOLirkeytM7n0ei4ZwarGn
	qgEsSa8C+kt3eQiaFNvJ0Nkg2ShxmrdnJryw+t6wW+7CxA3IeIGiNS5Zi8Z5AbtIfiiZalnA78v
	H0y/RoLBunQ3iEO/yJ9T6ZXjT+sLjmd0IiTutxjNW101bDp1FyS1tPH+GvuzAGM/2+9XcTS7qTv
	Hou96MnjATK0U1oWrFvQ3l45w2Kl4GyYEkoDslGMB5iYQd005Or+sE+IkjSSkmlnwMGDUt3EPtS
	DAu7kIBkRIVe2pNlDWK9nkkifOwFmjEGiEJLg5Rc/6qhlXpgpXMopshGgnOYIYdDLNrUwFD84ba
	MrxpcJZOf9fRREK+noaMJp5ejq3Mh7KMkrDn44SqohApOgijIaDBaB/CE2s8+HwiDCQaZ7qKPFE
	aDfayznNomb
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdcf8ce2f8mr373949515e9.19.1798561262598;
        Tue, 29 Dec 2026 08:21:02 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm541907015e9.3.2026.12.29.08.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:21:02 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:53 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 7/8] liveupdate: expose the sequence number for
 consecutive live updates
Message-ID: <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Export LUO's live update sequence number, so that fleet monitoring can
compare hosts on their first live update with hosts that have been
through several.

We want this because some bugs, like memory corruption, may only show up
after several live updates in a row.

LUO already logs the number when it boots after a live update, but our
collector can't rely on kernel logs from every host. Add it as
incoming/liveupdate_num, next to the incoming state.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst        | 2 ++
 kernel/liveupdate/luo_core.c                      | 5 +++++
 kernel/liveupdate/luo_internal.h                  | 2 ++
 kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
 5 files changed, 26 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 26f27c94990b..3d222c49d1f7 100644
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
index 27289ad969d2..1f526b445453 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -212,6 +212,11 @@ static int __init luo_late_startup(void)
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
index d25ea4be76b9..24e488d0614e 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -118,6 +118,8 @@ struct luo_incoming {
 
 extern struct luo_incoming luo_incoming;
 
+u64 luo_liveupdate_num(void);
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index ab3f0f84b49a..a3adb3a7aa5a 100644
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
2.98.0

