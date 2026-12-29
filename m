Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561239;
	b=I70vNux+rXXeWYhcimkQ9W4xza1f0KXIdC1FcXSYJK/JYqukQGH/DZT6UqvM9n+DTXxL
	 PXYJqGx/vy4R/E1NYr64Wjpuc46C5yDZFRgB5BZIir7PKr6KmbdHkY/j67KT7dDmK+Cv5
	 R1pJ7VDI/Oag8K4J3g2MQRCABl5PDV5AFXXFQVXyDZ+riNXEgYoARixPpBTUYEzyvhkB0
	 C19lTbKfxDODXzaiC3rXGyQm36bVcaL2g09SXR0nAM6x/bLBd605cUYPZTEyiEYd57Sgb
	 M84mnseSROjY6r04+n9FhNTSakmRN1zSiWTyGZ4iQQgDRGqWD4tx4EhoJijTI93iZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ynRjpJM/Zal9d0aQtHbMTqThF0qSBEEb5ZrS7jJBiFM=;
	b=Z96OCrvtMN2ML45o4SduZuBIgy+jJSTZNj4EWcZejRk2qr3TiEX7o4lLWzO6IGOD+hJ6
	 wr50hZ2jPwuNABZ1JYme2t71WYD0A8hDAh1i1tCdzvGJ+Ud2y6+KID+ngfZflNfLxreZH
	 +2wegiMEMTeIiztVJyOTsL0rgCspyHyGiv/cWBBCmPobk7o7c8+ImyZ/1w4uLal9tXGNc
	 sjEQR0L0axnkmXsSwQfCSCPyR9GTk2GacGAVhAuFH04/tFFe5AlkSOBQz5jg1euDY9067
	 BWbpD3zUclqyopJmyenMLpskNoFqsohzNiRwcSmmjED24FnyDr20dsDe+M5+Z0/turw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=r8mOOewP;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8297F606B014
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 16:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8297F606B014
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=r8mOOewP
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efdb556955so3472191f8f.3
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 08:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561237; x=1799166037; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ynRjpJM/Zal9d0aQtHbMTqThF0qSBEEb5ZrS7jJBiFM=;
        b=r8mOOewPyh0s+AFFvDpepjf/jjsDlyv9OGbNHcZq0BJ0NgNEk/NqwVZn5sufSYkqt6
         mDt2BmaBvLAh9uTis0R1Z6FkSq+7V35c/EpmdNaylkylVw2pU8XU+HSu5f+tUT5qDSx8
         dQqKGm2ZI4TTLkhnEbcjXqYkrTPVLZa+Evb+g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561237; x=1799166037;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynRjpJM/Zal9d0aQtHbMTqThF0qSBEEb5ZrS7jJBiFM=;
        b=YohJTnTMZCDwa5QdjBjLwkVRcozpOfVWkKi3s1ubCCqSZLYdhaaGsHDQOjXS5M5aIU
         +UOcB78wuQq70NsLBaUAVtE0O7uCw15+f8cew9NqxfHnxRXMngeRe14QPNc/xGljCMCT
         k3JoUqAPNmU3nO3W373PEUK5HqaERz6baqsD/hm1QKIHALsBxZhSZJSLLQptH/JQmrRE
         Bms7wgulWK0FZ58AkVoV9HzIKus37SZhrNikjFUcILWaNEORWlzi2sGZ/jg7AZWAlRjz
         DakHGmHAncDmcBtMLjkh4Sh+UjE4iWxuifhhrsGQlwLhEE7M8gAKiNcYFK4YDCL4AMHg
         okSQ==
X-Forwarded-Encrypted: i=1; AL+hErF9QPy8FQIa0lGJsTZls7FAM0L7iUOKLUqN3bMT9muUxSbLRJkcw3TKv8E321qVr38PYQuctFmIE8mIBfsW7NM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5yaXmVfhV5h5X4iV3qB7U8QiVey7e8laGJy9sHNU9xPQLGRE+
	NlfA+j6nQNPBKEM1nG3hXkbdE1VTutK9I+/beGQAGl+XLdiZjKuLwZ4bknDVYWwJ5z0=
X-Gm-Gg: AZFdTZfhNm0RfQEFSzdoIyDWrgPIGRponfVV+MdQ9u9+wW53OzGM4i/oDtndbJSU2Od
	T4E8FCZ2VVFdcb/VYjmcfgT6lehJwSVShjkvSOOTBMIuZThxjDBaa5Adtu7nysmDRaI9vRNrffy
	UAbTEc8/eAoMeZQu3PtWSb8F1PfVO7+oF/hK8Sp3NiTrWSYk/ZAGMja29tyFlA6UbFeTQjVRGlE
	eqBj/upmjqxymT7h479GTE4pyvbPTjWQBkTEWGHlhdYsJecE7JZvFqCIEogcagsBXZrby95TfoM
	zXYb7oR51hCfn/6JoKlMHNlYqepndN64otUxJ2TzTLRrDc7dh7DkA/V9Y3jwdRo/URZ5C2b/FrB
	plRXoE+S96tR5jnKIJB06q5n+f6WsUON0sgQV79pV7ZKDmPwvGN28jssr+YYFGagljp1tfDCWzm
	YkWRvYI4PDZL73JbBXCIDMqwXdL/XJ5bk7A6s7jls5l27cW3Rro5I9fV1E65jibbc5ExTByH8g5
	h34HNFKmEn/bWEZthJHIGae6+qkvhtpWl2//ymAgDPZ5DSP2zcfI4Hdk3B5MmNfZY+lHbgPslbJ
	Eh2tM+QPRq+Yp/LYHQu2E7a8riwXzSAl4SUxZ3h1Q0yYFi2RLZ6jgZuQrGKSwAV3luZavzQ/zTj
	N3bctWYdHNxxCf+0sl6EMe/yBIizUkWPn35rOr3y+sw/P7VL9GlgzO1+TGIQi0Cgqaobiuc4oTq
	aQYRK4sLHaSGwTf5vBxfqIIp/++XWekVev1MwXdLMs6u8ucRQKK3MJ1m6HXqbN1lY/TLBjBlzTj
	4ZcIW1JnfvY
X-Received: by 2002:a05:6000:25ca:b0:4f1:5493:5cdd with SMTP id ffacd0b85a97d-4f154936057mr22269994f8f.37.1798561236894;
        Tue, 29 Dec 2026 08:20:36 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm45703030f8f.15.2026.12.29.08.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:36 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:26 +0000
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
Subject: [PATCH v4 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <9f058b8bf37126f1a03153092c28f2e90364821a.1798561164.git.chris@chrisdown.name>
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

At Meta, we want to use live update to upgrade hypervisors in place and
preserve service fd stores across systemctl kexec. Our kernel rollout
stops automatically when host health checks fail, and it needs to stop
if the new kernel can't give back state that a VMM or service handed
over.

Today only the process that opens /dev/liveupdate learns whether the
incoming sessions could be deserialised. Opening /dev/liveupdate to
check would itself trigger deserialisation on the first open and can get
in the way of the real restorer because the device is exclusive-open.
The collector polls procfs and sysfs, so it needs a result it can read
after the event.

Expose the incoming deserialisation state as
/sys/kernel/liveupdate/incoming/state, so a collector can stop the
rollout on state=failed.

LUO has no sysfs directory yet, so this adds /sys/kernel/liveupdate in
its own file, luo_sysfs.c. incoming/ is a kobject of its own rather than
an attribute group, so that the next patch can add directories below it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 22 +++++++
 MAINTAINERS                                   |  1 +
 kernel/liveupdate/Makefile                    |  2 +
 kernel/liveupdate/luo_core.c                  | 11 +++-
 kernel/liveupdate/luo_internal.h              | 30 +++++++++
 kernel/liveupdate/luo_session.c               |  3 +
 kernel/liveupdate/luo_sysfs.c                 | 65 +++++++++++++++++++
 7 files changed, 132 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/luo_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
new file mode 100644
index 000000000000..1e01b9daebb0
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -0,0 +1,22 @@
+What:		/sys/kernel/liveupdate/incoming/
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:
+		Incoming Live Update Orchestrator (LUO) state.
+		Present when live update is enabled. Each attribute is read
+		independently.
+Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/state
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Status of incoming LUO sessions:
+
+		- "none": No sessions were handed over.
+		- "pending": Deserialization has not finished. It starts on
+		  the first open of /dev/liveupdate.
+		- "deserialized": The sessions can be retrieved.
+		- "failed": Deserialization failed. Opening /dev/liveupdate
+		  returns -EIO.
+Users:		system monitoring
diff --git a/MAINTAINERS b/MAINTAINERS
index bbd8d7748bd7..875e1f32d5e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15546,6 +15546,7 @@ L:	linux-kernel@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-liveupdate
 F:	Documentation/core-api/liveupdate.rst
 F:	Documentation/mm/memfd_preservation.rst
 F:	Documentation/userspace-api/liveupdate.rst
diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
index b73e19587f7f..9e339f70cdcc 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -14,4 +14,6 @@ luo-y :=								\
 		luo_flb.o						\
 		luo_session.o
 
+luo-$(CONFIG_SYSFS)			+= luo_sysfs.o
+
 obj-$(CONFIG_LIVEUPDATE)		+= luo.o
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 34422b81beaf..27289ad969d2 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -75,6 +75,8 @@ static struct {
  */
 DECLARE_RWSEM(luo_register_rwlock);
 
+struct luo_incoming luo_incoming;
+
 static int __init early_liveupdate_param(char *buf)
 {
 	return kstrtobool(buf, &luo_global.enabled);
@@ -198,10 +200,15 @@ static int __init luo_late_startup(void)
 		return 0;
 
 	err = luo_state_setup();
-	if (err)
+	if (err) {
 		luo_global.enabled = false;
+		return err;
+	}
 
-	return err;
+	if (luo_sysfs_init())
+		pr_warn("failed to create /sys/kernel/liveupdate\n");
+
+	return 0;
 }
 late_initcall(luo_late_startup);
 
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 6c034be2d390..7022854febda 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -77,6 +77,30 @@ struct luo_session {
 
 extern struct rw_semaphore luo_register_rwlock;
 
+/**
+ * enum luo_incoming_state - Deserialization state of incoming sessions
+ * @LUO_INCOMING_NONE: No incoming sessions.
+ * @LUO_INCOMING_PENDING: Deserialization has not finished.
+ * @LUO_INCOMING_DESERIALIZED: Sessions are ready to retrieve.
+ * @LUO_INCOMING_FAILED: Deserialization failed.
+ */
+enum luo_incoming_state {
+	LUO_INCOMING_NONE,
+	LUO_INCOMING_PENDING,
+	LUO_INCOMING_DESERIALIZED,
+	LUO_INCOMING_FAILED,
+};
+
+/**
+ * struct luo_incoming - Incoming session state
+ * @state: Deserialization state.
+ */
+struct luo_incoming {
+	enum luo_incoming_state state;
+};
+
+extern struct luo_incoming luo_incoming;
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
@@ -123,6 +147,12 @@ int __init luo_flb_setup_outgoing(u64 *flbs_pa);
 void __init luo_flb_setup_incoming(u64 flbs_pa);
 void luo_flb_serialize(void);
 
+#ifdef CONFIG_SYSFS
+int luo_sysfs_init(void);
+#else
+static inline int luo_sysfs_init(void) { return 0; }
+#endif
+
 #ifdef CONFIG_LIVEUPDATE_TEST
 void liveupdate_test_register(struct liveupdate_file_handler *fh);
 #else
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..d4e895cdbae9 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -547,6 +547,7 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
 		return err;
 
 	sh->active = true;
+	luo_incoming.state = LUO_INCOMING_PENDING;
 	return 0;
 }
 
@@ -624,12 +625,14 @@ int luo_session_deserialize(void)
 	}
 
 	kho_block_set_destroy(&sh->block_set);
+	WRITE_ONCE(luo_incoming.state, LUO_INCOMING_DESERIALIZED);
 
 	return 0;
 
 save_err:
 	kho_block_set_destroy(&sh->block_set);
 	saved_err = err;
+	WRITE_ONCE(luo_incoming.state, LUO_INCOMING_FAILED);
 	return err;
 }
 
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
new file mode 100644
index 000000000000..87b423ac8c2b
--- /dev/null
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -0,0 +1,65 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/kobject.h>
+#include <linux/sysfs.h>
+#include "luo_internal.h"
+
+static const char * const luo_incoming_state_names[] = {
+	[LUO_INCOMING_NONE]		= "none",
+	[LUO_INCOMING_PENDING]		= "pending",
+	[LUO_INCOMING_DESERIALIZED]	= "deserialized",
+	[LUO_INCOMING_FAILED]		= "failed",
+};
+
+static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	enum luo_incoming_state state = READ_ONCE(luo_incoming.state);
+
+	return sysfs_emit(buf, "%s\n", luo_incoming_state_names[state]);
+}
+static struct kobj_attribute state_attr = __ATTR_RO(state);
+
+static struct attribute *incoming_attrs[] = {
+	&state_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_group = {
+	.attrs	= incoming_attrs,
+};
+
+static const struct attribute_group *incoming_groups[] = {
+	&incoming_group,
+	NULL
+};
+
+int __init luo_sysfs_init(void)
+{
+	struct kobject *luo_kobj, *incoming_kobj;
+	int err;
+
+	luo_kobj = kobject_create_and_add("liveupdate", kernel_kobj);
+	if (!luo_kobj)
+		return -ENOMEM;
+
+	incoming_kobj = kobject_create_and_add("incoming", luo_kobj);
+	if (!incoming_kobj) {
+		err = -ENOMEM;
+		goto err_put_luo;
+	}
+
+	err = sysfs_create_groups(incoming_kobj, incoming_groups);
+	if (err)
+		goto err_put_incoming;
+
+	return 0;
+
+err_put_incoming:
+	kobject_put(incoming_kobj);
+err_put_luo:
+	kobject_put(luo_kobj);
+	return err;
+}
-- 
2.98.0

