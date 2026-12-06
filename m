Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595461;
	b=FebLj8PeZif3fWSXcVdib63VuEewH8tVRlTNjPmRflPC7Ptau7gBuLZqw87rWxBcZGyM
	 Yqqi5QIkviZECufRGKc1nF/Xb8VQ6L3aqIHzj4pYv3A17uviwivNsuioV0dfYtOzqn8Ju
	 3JYhYD4kbNrXa8nJ2vxjoTHTDTRUIc2fw+sfwh2tZDAXEZm1O04JGuzbyieh6Im/BpLXL
	 wJQ9kigf14fnULHC+y+UI4KW+lQ6CTLa4J28wExyjfwegY6TFF3Rm6MzVfNRsSL5OiKeW
	 0GEKGxu80KCjPBPL72y8QS0UZ+HwaVGmxY8XBIrSxp+B5brtEu1u+VJFlfVdfJSp4hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
	b=qiDc1WxG10ahs9Dd+QpNh95DhTcaQ5hEI6OHhGzbMXZSHr1CGqvyfGBpa33udfSKCop5
	 lmptiihG8mRAWldvaiGCHmCJIznFU+PnKoc6bsLjKkkYgnEQPjkrPmMQ1vAvgjobKKDne
	 CRqv/YDRFbgi2hw8TBE/+6v9kMaHhY+iSSZ0/9nbMtJd7C/VurIz5iGxKr31pb9Z3mV0H
	 Wy4O8X3mW/EQiDNfBWEnmTMZ4miprdn8pxLjZMa/tB/e3wAGiK4lUq7KH0IdtspxKSpw/
	 Pu5MqqrnY7388iWoJJab05Ra4f0iUPMxv5TWNffCCAmCX3nCP0QK9uDUrJRkTpcerMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=coSjFv1O;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E21D606A33B
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 22:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E21D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=coSjFv1O
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-67a1a96329cso1041997d50.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 14:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595460; x=1797200260; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
        b=coSjFv1OXVRRlYKZ+Owx0ijYew5R6WDB9k4u4xArLQQFP5v8lZ888o5kjlORObnQ5P
         U6gUaOqJ/ucbnnYDJ2BtVDtEWQh+sMh//zMC80D5FOyiguahMYTjXzUpfB5dWq7ILIeY
         4u+i8sGmfKLE/h6dJ7eEd2ciyp2Khey2pM9WM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595460; x=1797200260;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
        b=Ni6IaqXjPO1qFo2kCfsAf1XFP1s8B0ROUagEHZB/Iomb+FyRHG+RgBtvTVO/yETjvX
         F8Z3MtTRG5597YMr0/UkPtub0NRWvowSQVaOklALEStzqBwtUKi7McozHCDSxqLHTRgW
         ebWuMMo9QY0hgk9FQAsRhHxG8j6CHTLtDNpB/k1sPUyWdQEj6oKAmRCqEAoO5OQf1FuA
         57HSxz9Lm16DNcjjB+P5B6DcOvmQfV5Y6rC3+cL2smuHhWlV6mZYpyOFj1HDee842zOF
         V0/4wUJnSE+WBeHmXf0K/b79WRtNQNYGqdw0X59Qiqvhg70j032wtVWaBlhGWkgVizgv
         02RA==
X-Forwarded-Encrypted: i=1; AL+hErEJpGhtPAsa1zVsHepdJYDkS17G2fh0gAFqCAgc1fA6EcZxQYRDUXiDzIndY/eo3FMQhP3d9L2+JMzZxugoCVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6a8la9cFbtYrKMpTOQUZDmwH5KbGFOv3UmiIAANNSR3YTLHeG
	VqMczR7/Gsh16wcEbR4Mte9LBUh4j/iPmX1Zy8y6LWxikcfmhaKmQ8wxj8KGl3bLbek=
X-Gm-Gg: AZFdTZdGveMTq2Xv6CkKp7XmXg170QH6gxicunQ2jPlX1LA0d8JihP3zmX9dnvzb604
	IMlmXjj36/8OqB/oz8rFfYqOjPLI2k51RIU3xRDEIXoQRHcbBajX83jFCNV8ph49Iv+G1fHHN31
	Dii6KRgWnok5QiupmascPBGFN5xulEuRo8biOQFaTOm4oIakTS7Zi0u/kSTNmGxiC/R/1bYxak2
	lXk7qTbdURUsdO4Xc7qTrGajnmEW2fVH4Dlbb1bltPMZLfC2BqNvSRCMOtMealkKmAZJCBfaR10
	QkjeL9D0ZSxnYPmoH4gcb2g+lK4YadZC6Y6vePpzjXvmvCH+9SnCjaguWlT7cs3PkUyf9tOuIXV
	FOHy4FfIgqJV2Gpgjqz5OV0bz0ZXJDVrQXQUncFLgdq4I1G+wSv3QKUXR134r0c5Y3PQzWHyEko
	XrB6Z92hQ5/XLCuy/l5j9umHiYLMT6K1SiCY92nkPLAkOGslHLDqtfcHVoJTHOpbBBopXa8p7DG
	lTKNs1THDeksYXliTNmqOkVxXoHnnsIEQm3zvmeBkKXQPgwe4T0y2bt6j+es7ZrcVKlJ/xWN8xM
	Dobu+o57sMlK+Wue4NAtSSQaZEuPUsVv4L2N2XSlLAnKKGrq7KhMkWA9uu0SoTflL3neXNcLQkG
	eHgfQgaruMMBBCaeUTyuX+z9p0Z22LGs6nlsf5NMQHHjwEW1/Dcg2ylmiyGwJiXn2FHKWiMvZlu
	g57c90eZgi7p7LMsF56r57cJPFkBOviTCJbS6zRMOQWyEuUUlIwOEmC2JKzq7EghQ6nh3dWLbKa
	cxry66FFZlBKLFcIOkwZqM=
X-Received: by 2002:a05:690c:b91:b0:8b4:fc2d:2fbc with SMTP id 00721157ae682-8b6606521b1mr27180107b3.17.1796595459785;
        Sun, 06 Dec 2026 14:17:39 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm37824647b3.25.2026.12.06.14.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:38 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:36 -0800
Message-ID: <01b287b3d295e2589cd47fb59c814fa3dd870866.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
References: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] netconsole: give the console of each target a unique
 name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Since commit 0d97bae9abbe ("netconsole: register one console per
target") the console of a target is called netcons_<target name>. Only
15 characters of that fit in the name of a console and a target made
through configfs always has index 0, so targets whose names start with
the same seven characters get consoles with the same name and index.
For example, with targets called target_alpha and target_beta:

    # grep netcons /proc/consoles
    netcons_target_0     -W- (E  N   )
    netcons_target_0     -W- (E  N   )

The targets which netcons_torture.sh creates all register as
netcons_netcons0 in the same way. A target called cmdline5 which was
not set up by netconsole= is cut to netcons_cmdline0 as well, and that
is already the console of the first target from the command line.

That commit said that names could collide, and on its own all this
means is that /proc/consoles can't tell these consoles apart. It
becomes a real problem once something is keyed by the name. The
per-console loglevel series [0] adds /sys/class/console/<name><index>
for each console, which is also where the replay trigger for
netconsole is expected to go [1]. With that series applied on top,
enabling target_beta above prints a stack trace with

    sysfs: cannot create duplicate filename '/devices/virtual/console/netcons_target_0'

and the target is left without a directory in /sys/class/console, so
there is no way to set its loglevel.

To fix this, let's give a new target the lowest index which no other
target with the same console name has. The targets above become
netcons_target_0 and netcons_target_1. A console name shorter than 15
characters, like netcons_foo, can only belong to one target, so target
foo keeps index 0 and is still netcons_foo0.

The index is chosen when the target is created, and not when its
console is registered, so that the console keeps its name while the
target is disabled and enabled again. Choosing it means looking at
every other target. A target is on target_list or
target_cleanup_list, except while process_resume_target() has taken it
off both, which it does with dynamic_netconsole_mutex held.
make_netconsole_target() thus takes that mutex and
target_cleanup_list_lock as well as target_list_lock.

Numbering all the consoles from one counter would be simpler, but then
target foo is no longer always netcons_foo0, and target a with index
10 would show up under the same name as target a1 with index 0.

I ran into this while testing the per-console loglevel series on top
of net-next, with the two targets above. With this patch they get
different names in /proc/consoles and, with that series applied, a
directory each in /sys/class/console. With 32768 targets sharing a
console name, mkdir of one more fails with ENOSPC until one of them is
removed. The netconsole selftests still pass.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
Fixes: 0d97bae9abbe ("netconsole: register one console per target")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 65 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 4b546194f717..348ae1b7decf 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -25,6 +25,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/mm.h>
+#include <linux/bitmap.h>
 #include <linux/init.h>
 #include <linux/module.h>
 #include <linux/slab.h>
@@ -1850,6 +1851,45 @@ static struct netconsole_target *find_cmdline_target(const char *name)
 	return ret;
 }
 
+/* The index of a console is a short, and printk chooses one itself when it is
+ * given a negative index, so this is how many targets can share a console
+ * name.
+ */
+#define MAX_CONSOLE_INDEXES		(SHRT_MAX + 1)
+
+static void console_indexes_in_use(struct list_head *targets, const char *name,
+				   unsigned long *in_use)
+{
+	struct netconsole_target *nt;
+
+	list_for_each_entry(nt, targets, list) {
+		if (!strcmp(nt->console.name, name))
+			__set_bit(nt->console.index, in_use);
+	}
+}
+
+/* A target is on target_list or on target_cleanup_list, unless
+ * process_resume_target() is resuming it under dynamic_netconsole_mutex, so
+ * the caller holds that mutex and the locks of both lists.
+ */
+static int netconsole_free_console_index(const char *name,
+					 unsigned long *in_use)
+{
+	unsigned long index;
+
+	lockdep_assert_held(&dynamic_netconsole_mutex);
+	lockdep_assert_held(&target_cleanup_list_lock);
+	lockdep_assert_held(&target_list_lock);
+
+	console_indexes_in_use(&target_list, name, in_use);
+	console_indexes_in_use(&target_cleanup_list, name, in_use);
+	index = find_first_zero_bit(in_use, MAX_CONSOLE_INDEXES);
+	if (index == MAX_CONSOLE_INDEXES)
+		return -ENOSPC;
+
+	return index;
+}
+
 /*
  * Group operations and type for netconsole_subsys.
  */
@@ -1858,7 +1898,9 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 						   const char *name)
 {
 	struct netconsole_target *nt;
+	unsigned long *in_use;
 	unsigned long flags;
+	int index;
 
 	/* Checking if a target by this name was created at boot time.  If so,
 	 * attach a configfs entry to that target.  This enables dynamic
@@ -1877,16 +1919,35 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 	if (!nt)
 		return ERR_PTR(-ENOMEM);
 
+	in_use = bitmap_zalloc(MAX_CONSOLE_INDEXES, GFP_KERNEL);
+	if (!in_use) {
+		kfree(nt);
+		return ERR_PTR(-ENOMEM);
+	}
+
 	/* Initialize the config_group member */
 	init_target_config_group(nt, name);
-	/* The index stays 0, printk shows the console as netcons_<name>0 */
 	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
 		 name);
 
 	/* Adding, but it is disabled */
+	dynamic_netconsole_mutex_lock();
+	mutex_lock(&target_cleanup_list_lock);
 	spin_lock_irqsave(&target_list_lock, flags);
-	list_add(&nt->list, &target_list);
+	index = netconsole_free_console_index(nt->console.name, in_use);
+	if (index >= 0) {
+		nt->console.index = index;
+		list_add(&nt->list, &target_list);
+	}
 	spin_unlock_irqrestore(&target_list_lock, flags);
+	mutex_unlock(&target_cleanup_list_lock);
+	dynamic_netconsole_mutex_unlock();
+	bitmap_free(in_use);
+
+	if (index < 0) {
+		config_group_put(&nt->group);
+		return ERR_PTR(index);
+	}
 
 	return &nt->group;
 }
-- 
2.56.1

