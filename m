Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363865;
	b=wrctD2VP3WnMl3wEVLfx9ikdItlugaPGnlMFh+j6il3BKAl5RwRCABDqX0D4yQSplW8r
	 AMz2qDtDUpgnSKNEfujYtciyXNSSoakepdfOfItMhoBJvx1dsmTc07VsqEadGlgvPbAqL
	 tqFT6rm5yeVyvB+PZEUkDe/QomYO/Gx+Vq18P4HsRfq6eTMpxO2Zjuj7DCFGvU6PP25tf
	 j3sTBOktqt7R3D+oIb+UOWMIFP5qkwaxRLgVvI8rsVjM11h03y5LovposYnSjdhvjqYhb
	 lOJrNYASoGRz1ae0Wk8Ik2kCv0EboEhC7gyTjVf1YGpcolm36ujVgTavxN0KnLlzGNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
	b=MOy1Q9GBImgUnwh4kCPFCA5h6aU5R+4Z3kwJiNv1n7SBHI3BgTVrSLzuVGf/0qGRdsl9
	 nz1MOagu5zQIFbcs13jqwb59cK77nglLgo+KRIpVbVdDX3FrIguNdrAT5wvOPEKojCMcd
	 LwBRihPLl8NmB4EqoAsdldscl/XBIJgGZcQial/mo5wYIIUYUGRF3+YqjPY/fhOL4Kxw+
	 SGR5gmBWzgctYPI36ptBO7byJ2JZJBqvi88uTGnM4+fTQrkUkznSHVRjWx+YrTnagv2QI
	 GcqJnySrGadLKRcZnWuW2M7VljE9TKR9mp+y+83vwdQXwJUY/JXWBOHmxZvsmk4Po9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qVrb10M7;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7185606A33C
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 19:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7185606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qVrb10M7
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so11247455e9.3
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363863; x=1797968663; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
        b=qVrb10M7lGsmdB7ippexB4Rm2wk5ar2asPMMj6XlWT7VBJRTMeOjScT5hjrUERRgwu
         IAmMbf/n4BQ8JyfpKDDaRpnTfWoQlON6OCF37DAMiQbgApit1DnMLX53yGDj7Jl7egaN
         MLgGP7nEyrJIXuTx5LgF9bZ/dLy718PHq+c3Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363863; x=1797968663;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
        b=Z0/eLAA1XzyiG6SdC6yfvEzfqkP3TH72F5xe93aWVTBXVMI6GA35JsEa6ygrGAebxi
         LpL+8Orhrds0g0b6pWD5XbD0ZF5ZXWBNw3AFxAnYZalIYEWr8M0FAzJsAuBq0F7jaRES
         XLeYch/CjiijGoIXYwxS9uAlEocqCXkcB0psGJe4QJxyctwoRUnvCZJx/GfMITBek0Ql
         fuptFuV8ZwleDFl7Bti/iDaWjk4DJ9APiWyv30d0LJQ0Mzr25cw2CVoNnvsXLI99aLIN
         BGWWVxhZyO+L7d3tDBjUUqk9p7vxNC78Ab1Eha/aunggoJIAC18BOkSBZLvB+yM5XbM0
         9gCg==
X-Forwarded-Encrypted: i=1; AL+hErHjuGKA0tYqo/C9lkbwXpYVGlTn1R4f7QAd+3QOTR45/qj8qI5sCzh5vPPGlSDp9Zdy4JfXWmoYbbc3FZ70xFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEULQLqc9mW+EZfwSSFMbJJY6TBcwXuveEIFdw1XpN4xv0hLLTE
	wVNmXlCWcyhxbB0bXON+1eDaTGzzg1s0cwvUlwsq+Xrjv3nwXx/L4zKCJRPUlaqr8MQ=
X-Gm-Gg: AZFdTZdNfdbEXTJZy4SowFF+lyJxLIptL0V5lG3IStAMDUAl4z5BUJVDiCyMEN6c26L
	Oxex4Us6y4IfuK81U7Yo9XrENB5gK6ff1n2RfHyh6E7o9yokchKnlYkj+6NhwerMcPNrTka6WBu
	bvOvL+tAUr42rMTi/NDOiECr8d/Ug6g3b/Oac+RoTMfR0x7WDyOhadC7DzqPT5SHaQPBGZ0FK3O
	wdIofjHKz6V0rVT1CrhKKS69LKY40ieMzbV7LvakeANSNxZeKnaU5IBM0yZTp6hpH08FKbxiJn4
	wC1Q0chXqBTNMcP6VPxHSwH3ZL4D4LBgKiTejdQ5bbko0uYb+uKq4oHJIOKmoo77PnVvDwrGTLU
	2Ld8uLOxmeWCplFLigk04kYYHDfY+bv88N2Ivj+85HrF9lIM0ohf42r1rd9DSqscNQnA06uHUwW
	CuBpq1U86BeoR0lAbo7Hud8X4kCnhkR2Ntu3caAOP8d2OpyQLbHg6LiulpiOhzM2VgJP0t9JnRy
	vKy8x0UgAChowOSZCwCyGwt/vZ9gRX/aiXdyskDI3I9WAjel+aX+pm+zx14nfOG4d2TZBuoklJd
	UXDH+19YiSkMoqqr6MwW6pzSfxwIqH+dlch2/ycMI5goWpt2eSs31gZI/SX3BBNit1yUwRmnXji
	iOuON8kcvyY6292aByNh3NKEaGN8LBBZobmdJgdHxgO6Bgc+XtHp9RzEQFMZm030Afd40pJLepE
	br1od7BWAOw4q6kx3ne/OJUVp3I+P6vXs9v1jGWnxLXnOlWZJsyqRy4FSLW2l0R+uTzAM+YRkAq
	eSBKRwZ2lkNYKHoDn6NZGdzPiYnhQnaEP6jlunuM5Q05yEq3j+jgfxjEMvy6Ra4gg==
X-Received: by 2002:a05:600c:3e8d:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd936aa2e3mr458665e9.9.1797363862679;
        Tue, 15 Dec 2026 11:44:22 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm514640f8f.21.2026.12.15.11.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:22 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:19 +0000
Message-ID: <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 1/4] netconsole: give the console of each target a
 unique name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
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

This becomes a real problem once something is keyed by the name. The
per-console loglevel series [0] adds /sys/class/console/<name><index>
for each console, which is also where the replay trigger for
netconsole is expected to go [1]. With that series applied, enabling
target_beta prints a stack trace with

    sysfs: cannot create duplicate filename '/devices/virtual/console/netcons_target_0'

and the target gets no directory there, so its loglevel can't be set.

The name of a console can only ever hold part of the target name, so
let's leave the target name out of it. Every console is now called
netcons_, and its index comes from an IDA which all targets share. The
targets above become netcons_0 and netcons_1 and, with that series
applied, get a directory each in /sys/class/console. The targets from
netconsole= are created first, so cmdline<N> still has index N.

The index is allocated when the target is created, so the console keeps
its name if the target is disabled and enabled again.

A target's console can no longer be guessed from the target's name, so
the next patch shows it in configfs.

The netconsole selftests still pass.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
Fixes: 0d97bae9abbe ("netconsole: register one console per target")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 4b546194f717..54b70ff256c6 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -44,6 +44,7 @@
 #include <linux/configfs.h>
 #include <linux/etherdevice.h>
 #include <linux/hex.h>
+#include <linux/idr.h>
 #include <linux/u64_stats_sync.h>
 #include <linux/utsname.h>
 #include <linux/rtnetlink.h>
@@ -124,6 +125,8 @@ static DEFINE_MUTEX(target_cleanup_list_lock);
 
 static struct workqueue_struct *netconsole_wq;
 
+static DEFINE_IDA(console_index_ida);
+
 struct netconsole_target_stats  {
 	u64_stats_t xmit_drop_count;
 	u64_stats_t enomem_count;
@@ -731,10 +734,19 @@ out_unlock:
 static struct netconsole_target *alloc_and_init(void)
 {
 	struct netconsole_target *nt;
+	int index;
 
 	nt = kzalloc_obj(*nt);
 	if (!nt)
-		return nt;
+		return ERR_PTR(-ENOMEM);
+
+	index = ida_alloc_max(&console_index_ida, SHRT_MAX, GFP_KERNEL);
+	if (index < 0) {
+		kfree(nt);
+		return ERR_PTR(index);
+	}
+	strscpy(nt->console.name, "netcons_");
+	nt->console.index = index;
 
 	if (IS_ENABLED(CONFIG_NETCONSOLE_EXTENDED_LOG))
 		nt->extended = true;
@@ -1811,6 +1823,7 @@ static void netconsole_target_release(struct config_item *item)
 	struct netconsole_target *nt = to_target(item);
 
 	kfree(rcu_access_pointer(nt->userdata));
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 }
 
@@ -1874,14 +1887,11 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 	}
 
 	nt = alloc_and_init();
-	if (!nt)
-		return ERR_PTR(-ENOMEM);
+	if (IS_ERR(nt))
+		return ERR_CAST(nt);
 
 	/* Initialize the config_group member */
 	init_target_config_group(nt, name);
-	/* The index stays 0, printk shows the console as netcons_<name>0 */
-	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
-		 name);
 
 	/* Adding, but it is disabled */
 	spin_lock_irqsave(&target_list_lock, flags);
@@ -2729,10 +2739,8 @@ static struct netconsole_target *alloc_param_target(char *target_config,
 	int err;
 
 	nt = alloc_and_init();
-	if (!nt) {
-		err = -ENOMEM;
-		goto fail;
-	}
+	if (IS_ERR(nt))
+		return nt;
 
 	if (*target_config == '+') {
 		nt->extended = true;
@@ -2772,14 +2780,12 @@ static struct netconsole_target *alloc_param_target(char *target_config,
 			 */
 			goto fail;
 	}
-	/* netcons_cmdline<N> does not fit, printk shows the index after it */
-	strscpy(nt->console.name, "netcons_" NETCONSOLE_PARAM_TARGET_PREFIX);
-	nt->console.index = cmdline_count;
 	populate_configfs_item(nt, cmdline_count);
 
 	return nt;
 
 fail:
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 	return ERR_PTR(err);
 }
@@ -2795,6 +2801,7 @@ static void free_param_target(struct netconsole_target *nt)
 #ifdef	CONFIG_NETCONSOLE_DYNAMIC
 	kfree(rcu_access_pointer(nt->userdata));
 #endif
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 }
 
-- 
2.56.1

