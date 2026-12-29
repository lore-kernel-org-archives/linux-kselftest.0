Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561244;
	b=tk+GV72WrLR6U8CHjbftjmZMb6EzGSJRfOwr2CkzxO+Jg6J6TCTM0ODJOfYrIgNxwRM3
	 70UsjrAic8JjKbrgVQkH8G9EUSFJcb4uu9yr7h9tj+pcNCFInFQMoUo1Kv27qPSJItSsT
	 yETyTWUbx7JpM61SPOu1EhQWRUu2POIm1gojaCDQq+bO0Vt6AnWhn13CeIGW0si4pADON
	 xP4jJYidgeaWZHXy3VEAL6lkQuhBItwmwsbXTzLu8OX6CDOTT0S4pX0c4AB1pI2WiLeFj
	 84wG68Hw9QirhNOYwz5Hh6dV7RODnPaQMalGUcgDyAVWy2WrxhNkFGl/3e2lYCqSkIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
	b=2fzxqA0zxLMRBJqPRTIMC5Sxy410Bi55LLLCeVpwIZfDuHuao1eVS+eD7TBjOJa64rR1
	 bzrT0J28R48gJpVK0AwriBacWJovA6puhAgzhSGw5utfief6YMwbLJFby4UIH4Ynej81+
	 FIIS+c/xnM0zuxVRDTkU8sxUKCSThWai1UBS3DcHckwIm3E4oN6AXLc/6XhzAhLx02oQD
	 Cigj8IBsOJoz0A3K6yFSd3SrQZo3M3nzVXRuCIC3Eh22k89lox5vT76QUpLVXsHnIGWKA
	 02JlHCFi7oYpuienVNmJfXlVOF/hJgHx5VdV6MfIgY6Phlp+khYzNBsprSEUzKummog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WYZ0kjp+;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34225606A69C
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 16:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34225606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WYZ0kjp+
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso56234135e9.3
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 08:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561243; x=1799166043; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
        b=WYZ0kjp+4Za/78bo6RrxTDltcWMTGPvilH7r856cO19TF64WAOkkYpJn+YKTlag7tz
         BLwZVpmw/jL9jkmgxAz47h8U9KFVRdLgzMugxRTVz1C57+4O/DbA0HLe2BbYqNw5DLty
         Y1R+gwBKvm8gl1bRjDVJuP5L1z8D/xSsaiUGY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561243; x=1799166043;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
        b=ZvP8ebl4PUbO//I0twVV8zXmqBGuFGkYNmABNd+oYHAd6KJxjnLAmUa7G5j0RwkMui
         S4B9AljFoqyBbnEwMH+9bfUDrDBA/w5ep7kd/pRDHA6IKZ2g3xVA8zMyFV6Yuhdto4Zy
         ZXJVveOH6Bq3tIhIbvzXVRYOexoOaFRl9zXEBB5cNsEsDuKRMg++ttpMNgrAU5sNC9+0
         iWTvYaeul43fKcl7s/A/ljQ4xW5wEQDec/e/Yv1+cnjBnk26smaNQIQrwLNpCuR8Hn6U
         Xn3+rNs0vL1EWeHRIXSu0Ianvs08TTqvfbAMUWjUV8jzA4wxPb5h6oOHCbxH7Ty9wMQt
         xq5Q==
X-Forwarded-Encrypted: i=1; AL+hErGtN6NtSrXJqtOyTmWUnxfDhCLgQJnH+eiO6xiYMzv0+5nOL7H0gf/eeOVqsCnU1EQUagpYtsAFrvNstW9vi1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtzfclS7nu1zh0YV9hSG/C/gEtnNuIjdgl69V/PprddBUab7aU
	/tPn713mLza8BsSObuEOPNYuqfbO7hzfWuHDyGCdh2yvdfvoXO3Yy9bPSXLSSTznc7Q=
X-Gm-Gg: AZFdTZdIZk1u4m08CO3FZePMHuCqbcTw8ocLZy8x0V3rIG9imw5x9GidKA24wdc0fj+
	vfVEwn50M1FoKD45oPach+ygg5d/0lroiUORJ0pRhJeHPzQd73eProRiNcVK0+ziZY8pB4ClOJT
	XzTqqLExqeggAzXYb9960ANpjgmnqAnIISVTWwjvJMPLsvMXKXtOzI1o4N8QZuQH49BZMnmbmxd
	ANMtPhE9/hLsFHOPWeZcHG9czP5mc+37qGFPyjmJzJ9/vE6I05cinXKWRG/iWQZ3S+jN7tE7pia
	7U47aOsvRxTFFI/RuAM+MXNMFYrPvE3JjWNMHFnj65JhWPC4JNaCLL4sBv1V571jMxMGvXNUCol
	oB97oZQZnmdoA+F7Dc05YGLSz8Z8VWKnHhJ/nQ0SCux7Ty/WRHOe0UUmiwBnQfOApyChgXOF1H/
	L2ePzuGj9whNjE4XbygzfsrHrf+vOoqygBZABUOgAnnAsMnX5bODXFLKhMHVR0hGb2UoZ7UmJ07
	upwE8h5uZETxBRH38q+Niva6l7m1ksK3l+p/xvVn+ldmC3n80eXzLKP0vBK0VXjPzK0n78M36wF
	dlM3r86Va8AQYQ/mPK14/59oUyQCo2EzcrVsF5A/eEa8TTX5oQMneXR1FVTFVoRVChuy6667og9
	F1LlKGpvjL5ofMEDayiiy99rdNz/ZirqJT4pvH7kSUH5hzxf4O45dnKCbCaxIaaZK+xdmVS2P7C
	DM4zJEdEAf6JwH55TsK8/yL6rhYUZSrlCktluwn6XMc2PBEWd8GI3I+yo+lPsbtl/KvUAgXtjHC
	AmY3tL5dgh3
X-Received: by 2002:a05:600c:1987:b0:4bd:ccad:aecb with SMTP id 5b1f17b1804b1-4bdcf8c7071mr398632295e9.12.1798561242584;
        Tue, 29 Dec 2026 08:20:42 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm257035445e9.3.2026.12.29.08.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:42 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:32 +0000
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
Subject: [PATCH v4 3/8] liveupdate: add sysfs counters for incoming sessions
 and files
Message-ID: <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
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

Our rollout also needs to stop if a file can't be retrieved, and we want
to track files that userspace never asks for.

Today the process that tries a retrieve sees its error, but a fleet
collector can't see that error or tell whether a session went
unclaimed.

Add counters for the incoming sessions and files to
/sys/kernel/liveupdate/incoming/, with a directory each for sessions and
files, so either can grow more attributes later:

    sessions/count
    files/count
    files/retrieved
    files/failed
    files/dropped

A collector can stop the rollout on files/failed > 0, and track files
that were dropped or are still held. The session owner already knows
which VM or service it belongs to, so there is no need to expose session
names.

sessions/count and files/count come from the metadata the previous
kernel handed over. They are counted once at boot, so a collector can
see what was handed over even if nothing ever opens /dev/liveupdate.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 25 +++++++-
 Documentation/userspace-api/liveupdate.rst    |  7 +++
 kernel/liveupdate/luo_file.c                  | 17 +++++-
 kernel/liveupdate/luo_internal.h              | 19 +++++-
 kernel/liveupdate/luo_session.c               |  8 +++
 kernel/liveupdate/luo_sysfs.c                 | 58 +++++++++++++++++++
 6 files changed, 130 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 1e01b9daebb0..63ad884ab34f 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -2,7 +2,7 @@ What:		/sys/kernel/liveupdate/incoming/
 Date:		Dec 2026
 Contact:	liveupdate@lists.linux.dev
 Description:
-		Incoming Live Update Orchestrator (LUO) state.
+		Incoming Live Update Orchestrator (LUO) state and counters.
 		Present when live update is enabled. Each attribute is read
 		independently.
 Users:		system monitoring
@@ -20,3 +20,26 @@ Description:	read only
 		- "failed": Deserialization failed. Opening /dev/liveupdate
 		  returns -EIO.
 Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/sessions/count
+What:		/sys/kernel/liveupdate/incoming/files/count
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of sessions and number of files handed over by the
+		previous kernel, respectively, as recorded in the incoming
+		session metadata.
+Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/files/retrieved
+What:		/sys/kernel/liveupdate/incoming/files/failed
+What:		/sys/kernel/liveupdate/incoming/files/dropped
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of successful retrieves, permanent retrieve failures,
+		and files discarded at session finish without a recorded
+		retrieve outcome, respectively. Each file is counted at most
+		once, when its retrieve outcome is recorded or at session
+		finish. Lookups of unknown tokens are not counted.
+Users:		system monitoring
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index cdd74627ab75..d9d7b5f9a39b 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -45,6 +45,13 @@ For details, see:
 - `sd_pid_notify_with_fds(3)
   <https://www.freedesktop.org/software/systemd/man/latest/sd_pid_notify_with_fds.html>`_
 
+Monitoring
+==========
+
+``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
+and file retrievals without opening ``/dev/liveupdate``.
+See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
+
 See Also
 ========
 
diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..5580b9295f88 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -110,6 +110,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/atomic.h>
 #include <linux/cleanup.h>
 #include <linux/compiler.h>
 #include <linux/err.h>
@@ -545,6 +546,16 @@ void luo_file_unfreeze(struct luo_file_set *file_set,
 	memset(file_set_ser, 0, sizeof(*file_set_ser));
 }
 
+/* Record the first retrieve result. A negative status is permanent. */
+static void luo_file_set_retrieve_status(struct luo_file *luo_file, int status)
+{
+	luo_file->retrieve_status = status;
+	if (status > 0)
+		atomic_long_inc(&luo_incoming.files.retrieved);
+	else
+		atomic_long_inc(&luo_incoming.files.failed);
+}
+
 /**
  * luo_retrieve_file - Restores a preserved file from a file_set by its token.
  * @file_set: The file_set from which to retrieve the file.
@@ -613,7 +624,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 	err = luo_file->fh->ops->retrieve(&args);
 	if (err) {
 		/* Keep the error code for later use. */
-		luo_file->retrieve_status = err;
+		luo_file_set_retrieve_status(luo_file, err);
 		return err;
 	}
 
@@ -627,7 +638,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 			  luo_file->file, GFP_KERNEL));
 
 	*filep = luo_file->file;
-	luo_file->retrieve_status = 1;
+	luo_file_set_retrieve_status(luo_file, 1);
 
 	return 0;
 }
@@ -724,6 +735,8 @@ int luo_file_finish(struct luo_file_set *file_set)
 					   struct luo_file, list);
 
 		luo_file_finish_one(file_set, luo_file);
+		if (!luo_file->retrieve_status)
+			atomic_long_inc(&luo_incoming.files.dropped);
 
 		if (luo_file->file) {
 			xa_erase(&luo_preserved_files,
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 7022854febda..d25ea4be76b9 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -8,6 +8,7 @@
 #ifndef _LINUX_LUO_INTERNAL_H
 #define _LINUX_LUO_INTERNAL_H
 
+#include <linux/atomic.h>
 #include <linux/liveupdate.h>
 #include <linux/uaccess.h>
 #include <linux/kho/block.h>
@@ -92,11 +93,27 @@ enum luo_incoming_state {
 };
 
 /**
- * struct luo_incoming - Incoming session state
+ * struct luo_incoming - Incoming session state and counters
  * @state: Deserialization state.
+ * @sessions: Session counters.
+ * @sessions.count: Sessions handed over by the previous kernel.
+ * @files: File counters.
+ * @files.count: Files in those sessions.
+ * @files.retrieved: Files retrieved.
+ * @files.failed: Permanent retrieve failures.
+ * @files.dropped: Files discarded without a retrieve outcome.
  */
 struct luo_incoming {
 	enum luo_incoming_state state;
+	struct {
+		u64 count;
+	} sessions;
+	struct {
+		u64 count;
+		atomic_long_t retrieved;
+		atomic_long_t failed;
+		atomic_long_t dropped;
+	} files;
 };
 
 extern struct luo_incoming luo_incoming;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index d4e895cdbae9..fb4fcde1d951 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -537,6 +537,8 @@ void __init luo_session_setup_outgoing(u64 *sessions_pa)
 int __init luo_session_setup_incoming(u64 sessions_pa)
 {
 	struct luo_session_header *sh = &luo_session_global.incoming;
+	struct luo_session_ser *ser;
+	struct kho_block_set_it it;
 	int err;
 
 	if (!sessions_pa)
@@ -546,6 +548,12 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
 	if (err)
 		return err;
 
+	kho_block_set_it_init(&it, &sh->block_set);
+	while ((ser = kho_block_set_it_read_entry(&it))) {
+		luo_incoming.sessions.count++;
+		luo_incoming.files.count += ser->file_set_ser.count;
+	}
+
 	sh->active = true;
 	luo_incoming.state = LUO_INCOMING_PENDING;
 	return 0;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index 87b423ac8c2b..ab3f0f84b49a 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
+#include <linux/atomic.h>
 #include <linux/errno.h>
 #include <linux/init.h>
 #include <linux/kobject.h>
@@ -31,8 +32,65 @@ static const struct attribute_group incoming_group = {
 	.attrs	= incoming_attrs,
 };
 
+static ssize_t sessions_count_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_incoming.sessions.count);
+}
+static struct kobj_attribute sessions_count_attr =
+	__ATTR(count, 0444, sessions_count_show, NULL);
+
+static struct attribute *incoming_sessions_attrs[] = {
+	&sessions_count_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_sessions_group = {
+	.name	= "sessions",
+	.attrs	= incoming_sessions_attrs,
+};
+
+static ssize_t files_count_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_incoming.files.count);
+}
+static struct kobj_attribute files_count_attr =
+	__ATTR(count, 0444, files_count_show, NULL);
+
+#define LUO_INCOMING_FILES_COUNTER(_name)				\
+static ssize_t files_##_name##_show(struct kobject *kobj,		\
+				    struct kobj_attribute *attr,	\
+				    char *buf)				\
+{									\
+	long val = atomic_long_read(&luo_incoming.files._name);		\
+									\
+	return sysfs_emit(buf, "%ld\n", val);				\
+}									\
+static struct kobj_attribute files_##_name##_attr =			\
+	__ATTR(_name, 0444, files_##_name##_show, NULL)
+
+LUO_INCOMING_FILES_COUNTER(retrieved);
+LUO_INCOMING_FILES_COUNTER(failed);
+LUO_INCOMING_FILES_COUNTER(dropped);
+
+static struct attribute *incoming_files_attrs[] = {
+	&files_count_attr.attr,
+	&files_retrieved_attr.attr,
+	&files_failed_attr.attr,
+	&files_dropped_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_files_group = {
+	.name	= "files",
+	.attrs	= incoming_files_attrs,
+};
+
 static const struct attribute_group *incoming_groups[] = {
 	&incoming_group,
+	&incoming_sessions_group,
+	&incoming_files_group,
 	NULL
 };
 
-- 
2.98.0

