Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802887;
	b=Eb5D1K2DDGB1wgVnH0jh7BRnz3AKyLldazbVrftrCcuLU5fjE4HKx2lbE+rmDvhQx520
	 PhJl777JzqYaIJ0Sc7tXUPf9nYN3iyCIIt9MchTeY6OPIck8vQXpX2J5Sjjzvr4PehK7G
	 dQDQJfGpaIV5p7pR+e+4f8KzCa0bWQYKhv70aFMADIcfT0Jbr3eUDAZCvOSiXtt7aF732
	 x2oNvLY2dDO0AHdyOIB0tchCxewugKEXi6ec0KumHMmGl2qWHGphNs2a50MOqbDlrNq7j
	 xLPOEZqtFUScy0KihezOG9vo6U4YHk+nM+jvumij9AJ2iU/0ZbZ881998RqN9nHGNGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
	b=34cCpVyItN6jBDHYyKUzEbJuNdvSJd5laVdjI8WYxOV2pQyuOTLgMht7spVXY1IyJXx6
	 CkdxB17UUelJl+K92HdYkOo8iJpdw+4kVc8tdhlRa3+B00A8dkwGyWnfgQRzpHj2vswcu
	 RxFk1xMMNrJvRA04WJ+cyoHG4BNlo3Ky8VIAxtT4hp9322HYrKYfEFuJoPOD/uxiq2ZG6
	 9DBy9cw435hl+s92H2GXFgnW7Z61Nn7TY1oWxPviclLrCCzr2NiNr/EuJMGy7OYTpV37+
	 znaPxJEHAXh1ZGWXeKMrcaB4VI0ddVm3Sy+EzUmJs3Wbsx+HOFUyZJ3FOScf4eQA5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wTGygpMs;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA57606A686
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 21:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA57606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wTGygpMs
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso19502955e9.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 13:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802886; x=1798407686; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
        b=wTGygpMs71NCjsghNtrSI+L+839p7VO+UfjJjCiJekqtPoIMI7ZPrbr2L8Ta1DOwgZ
         /KtxXOeqsugN0feijdYWRkiMk5A57GIqQTra8iGMQ4K7fF9MnP1YpF1eqti3J88BJuxZ
         AtM6kG+rQIAw6RmPj6ILtmM1xmFuV/0Q1MaQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802886; x=1798407686;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
        b=tL95e61e0R8ctBXRXCG0geyxBFhKxv+m8XH8lXI5YPIp/LvVFtddMO+ISiqUpD5uNj
         1gCAUp5djhl/qnA75lizvALQmEAi3/VI1A9C8lMrJujIuqtPO4qwtzv2NG7TD8pxag+2
         9jFc8g/TQLTiOBN8W62eTDa42y5zLoX3nhEB6zelUgKQuUR/X76Mh+DWwU4dr7KS1wIZ
         qByYzaPfkSkQAVg3bT7a4+fJhTdXJCtf8mNSkEH4qCz202N2004AfRl0branhoHlNI9D
         kHhd9xRFE7hIYF/zJYnvjOXVAAPzcVWKIP6k+FnWTJpbGuSQKVwYlY7vXmHTk4KirAV4
         6gxQ==
X-Forwarded-Encrypted: i=1; AL+hErEDGpdFUx2Y8+MdoPXLmHfLyKNHOEYccfrQ8XG/q0rhQDgei1DQbMFNP89ElqrM/N5EzwK6LqBjflJWLt0jgHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uELFPmM7Oq8QfOX7BgMsmIdBSLOQy5vexfKwmwfXVX7FBq2MzJq
	Md8Tal9bl7zUarlOFtk25NL8ONAgwJOxCyf6PhdytWi3Fxzk60Zdi8AKaaiV1QS6lHk=
X-Gm-Gg: AZFdTZeh2iblVYVOEXTU9kwXagWmgQUcbIYSdfu5MBE3bf+EDBcElxhWdqyuj1nCCUC
	J4Ek6xLWWu132vPC9YOJnfEYgJMaO1gIgyBclyv8PhdDhsZkKDWQyF9ZTY257vnQquJXN+J9ju3
	JEKb9W5rWtb8TTKIvEJVPEAp8UyiLCkR+4hY9epP8Z8P0oFOK2KSCp/oZMES3HFAJ8GALjSBIv+
	CmtD8ZRx1Yzwkg1a5YaBm8Cx/P2hOjEG57u6jeFdbH7su50NTVzIDzAFWgCR07Lbq5zrSpgRzkp
	uAbC8K+aiJ3LvnSd/h1uM5Wbz+C5DBn89LIS4lix6p062yHs1Fw6D+bUjRBvmNvI+fi2L0BK+2W
	KKB+wsIwX5tDPBRglB5NyOviZPqDAWOtZlvGpfmYaq4QlTjALMn5ovdn5KOsQUFpESO8IndZwOI
	DJ/RWsQeNChbVwWJx0+SMg9zEs9OAFhZmB2cSh/Y82zlbgZ177fVnVG0+ElQGnFljIWjphKFGlZ
	/yUXLQLfItsixADBttipWwf8OaRSk+7a1kyzt5Gh332TYmTFVvCEXXDMv0Emn72MkTUAEbcdXQb
	rTcNM8PWYHK0BMdk+tk0F/SV1OconuLzj05Tw6LCMQwaxaH+XonWes8/teHEuRb7Ju3zmEDepnn
	Ao34FV7E5sNrj4nNR1S55V9IdZI9dj1g4uDxYTA51sxEvGMlZmmBoYQF+czu3L3rBltJtCYnnHG
	ZsQMu2uHlez+Lc61PxI/FC7bvT6TLLDiRnsTH1nvlIT/KAysBi37fYqS2bhMHOhvo20h+yyml8A
	OP0e/vocP34Qe1HkFbb8Gel5i2i+djEPO9hKGSWfx45OrUDBK5/WysSQ26S+Wlz
X-Received: by 2002:a05:600c:a00e:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdb2482340mr89889715e9.0.1797802885666;
        Sun, 20 Dec 2026 13:41:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm145499935e9.0.2026.12.20.13.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:24 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:22 -0800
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
Subject: [PATCH v3 3/8] liveupdate: add sysfs counters for incoming sessions
 and files
Message-ID: <cb8c6c559f619b4d30f9588a0a2e09a4738dc7dc.1797802756.git.chris@chrisdown.name>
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

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 24 +++++++++-
 Documentation/userspace-api/liveupdate.rst    |  7 +++
 kernel/liveupdate/luo_file.c                  | 16 ++++++-
 kernel/liveupdate/luo_internal.h              | 18 +++++++-
 kernel/liveupdate/luo_session.c               |  4 ++
 kernel/liveupdate/luo_sysfs.c                 | 45 +++++++++++++++++++
 6 files changed, 110 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 928459c95d81..1f9facc38bd8 100644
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
@@ -20,3 +20,25 @@ Description:	read only
 		"failed"        Deserialization failed. Opening
 		                /dev/liveupdate returns -EIO.
 Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/sessions/count
+What:		/sys/kernel/liveupdate/incoming/files/count
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of sessions deserialized and number of files in
+		those sessions, respectively. Counts can be partial while
+		incoming/state is "pending" or after it changes to "failed".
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
+		retrieve outcome, respectively. Retrieves and failures are
+		counted when they occur.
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
index 9bda37b0dc4f..441b1494777a 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -545,6 +545,16 @@ void luo_file_unfreeze(struct luo_file_set *file_set,
 	memset(file_set_ser, 0, sizeof(*file_set_ser));
 }
 
+/* Record the first retrieve result. A negative status is permanent. */
+static void luo_file_set_retrieve_status(struct luo_file *luo_file, int status)
+{
+	luo_file->retrieve_status = status;
+	if (status > 0)
+		atomic_long_inc(&luo_incoming_stats.files.retrieved);
+	else
+		atomic_long_inc(&luo_incoming_stats.files.failed);
+}
+
 /**
  * luo_retrieve_file - Restores a preserved file from a file_set by its token.
  * @file_set: The file_set from which to retrieve the file.
@@ -613,7 +623,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 	err = luo_file->fh->ops->retrieve(&args);
 	if (err) {
 		/* Keep the error code for later use. */
-		luo_file->retrieve_status = err;
+		luo_file_set_retrieve_status(luo_file, err);
 		return err;
 	}
 
@@ -627,7 +637,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 			  luo_file->file, GFP_KERNEL));
 
 	*filep = luo_file->file;
-	luo_file->retrieve_status = 1;
+	luo_file_set_retrieve_status(luo_file, 1);
 
 	return 0;
 }
@@ -724,6 +734,8 @@ int luo_file_finish(struct luo_file_set *file_set)
 					   struct luo_file, list);
 
 		luo_file_finish_one(file_set, luo_file);
+		if (!luo_file->retrieve_status)
+			atomic_long_inc(&luo_incoming_stats.files.dropped);
 
 		if (luo_file->file) {
 			xa_erase(&luo_preserved_files,
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 964261c55975..41bc1a312d8e 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -92,11 +92,27 @@ enum luo_incoming_state {
 };
 
 /**
- * struct luo_incoming_stats - Incoming session state
+ * struct luo_incoming_stats - Incoming session state and counters
  * @state: Deserialization state.
+ * @sessions: Session counters.
+ * @sessions.count: Sessions deserialized.
+ * @files: File counters.
+ * @files.count: Files in deserialized sessions.
+ * @files.retrieved: Files retrieved.
+ * @files.failed: Permanent retrieve failures.
+ * @files.dropped: Files discarded without a retrieve outcome.
  */
 struct luo_incoming_stats {
 	enum luo_incoming_state state;
+	struct {
+		atomic_long_t count;
+	} sessions;
+	struct {
+		atomic_long_t count;
+		atomic_long_t retrieved;
+		atomic_long_t failed;
+		atomic_long_t dropped;
+	} files;
 };
 
 extern struct luo_incoming_stats luo_incoming_stats;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 382177c1bc04..fd9cd81f4255 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -582,6 +582,10 @@ static int luo_session_deserialize_one(struct luo_session_header *sh,
 		return err;
 	}
 
+	atomic_long_inc(&luo_incoming_stats.sessions.count);
+	atomic_long_add(session->file_set.count,
+			&luo_incoming_stats.files.count);
+
 	return 0;
 }
 
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index 7774e46de79d..e64c9993d8cc 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
+#include <linux/atomic.h>
 #include <linux/init.h>
 #include <linux/kobject.h>
 #include <linux/liveupdate.h>
@@ -31,8 +32,52 @@ static const struct attribute_group incoming_group = {
 	.attrs	= incoming_attrs,
 };
 
+#define LUO_INCOMING_COUNTER(_dir, _name)				\
+static ssize_t _dir##_##_name##_show(struct kobject *kobj,		\
+				     struct kobj_attribute *attr,	\
+				     char *buf)				\
+{									\
+	long val = atomic_long_read(&luo_incoming_stats._dir._name);	\
+									\
+	return sysfs_emit(buf, "%ld\n", val);				\
+}									\
+static struct kobj_attribute _dir##_##_name##_attr =			\
+	__ATTR(_name, 0444, _dir##_##_name##_show, NULL)
+
+LUO_INCOMING_COUNTER(sessions, count);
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
+LUO_INCOMING_COUNTER(files, count);
+LUO_INCOMING_COUNTER(files, retrieved);
+LUO_INCOMING_COUNTER(files, failed);
+LUO_INCOMING_COUNTER(files, dropped);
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
2.56.1

