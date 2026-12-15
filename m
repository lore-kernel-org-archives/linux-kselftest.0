Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363867;
	b=AaZ2jgvvFzTL6WJZMrYV5II0wiizXCUX9TC/Cxcwijmkp+t0ZyzyAYtyendk7c72DfTP
	 xPxKSYml1tnUvLJi2DKSk3woIX629H3FNdvg0Hg3DGfbAdMtirZGitkRqdPvGpZYuipXb
	 fNa4pa+7P/rcuyOgaogqaEaV3v7+XvNBaVLQzV04n3mrrmtvW/6Use0G39OU9X6lyGIbq
	 V6q5ZlmtEHBQaqMlQBnGUk6Rxbntzzr5OnuJ2swkDGKvODKpM7b12blaqHAALotE590K9
	 CLhTqaDn7ltRjdfYlb5CzCQg04OiRz+To352XgCDjckzkbZymWxx1t3ziDw6pxTmfCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
	b=sEZaHuHz5W2+IXunwJIdj1yFXKceB64C7uW2b840znIGcU4JdH4bYt/IYG9FHHd4qdjC
	 SGmypIHlaV7mcAub1CPSQ0GoTcIWf/oY0n5b8+nSP7Xxc5iiR9u1tBUINvUmP36ojOu7F
	 pXyR16YHioeq5PXQ34aP34UeqKwZvJOr0jNQ3h86BL6GO1y+gqpwgy8TKn811LYvf/Mcz
	 ecI65pm+1DQsqSpsWA//nYn7Ra/R4ww2MaZ3VmvvSQMpZV2sLNZ/sO3EXvV18i1Doly5k
	 w9zwEpn0FShUMbE/aC9dTylbgN573BiwwaFNQY7NqXjHiH7fbHCzMD99b69BAAZ1IbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jaov4bao;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07427606A6B4
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 19:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07427606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Jaov4bao
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so921074f8f.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363865; x=1797968665; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
        b=Jaov4baoOafg23f1B5dYUNrS8lu2baSuQdXwlz62ZBjvCbFFrXdOdMUnMxR1+Pam9Z
         Jzpy5OwKnyKX+5GYcypEuNjXjJpy/oV8HhYfepZNWQ9gt02y7sribZDErw0VkgkwaFDW
         b38fv4aoIpDmdvlt/exqAd4uSFr+0b79zF8qk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363865; x=1797968665;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
        b=s6LYRLX2usQsBqZeMb+aldYRPS1Xrd4XqRqQw1C5tEHtPFHGJLzkxZOnkB6OE3QTN8
         Ee0nlJVNXzlnRxfzE1KKYTa4GVfqGqjKPL1f0n66UFZpEekTd6s9tN6CTVXrICsbGqlf
         v5640zu8LW0z2WBRIL2gEe0xhb/5c2B2Zyrz78h9rn7iu5rxSkFiO5g0gR9OGOXdU/Dz
         jLT5rXxXSIDK2ZG7alR6RgJOe1qpCcKu4/XLtScEvu32KoILDYdO+Zk1BzFtkCA25Rqh
         H9xPZws0uhNITrWkK9SlTpkkpUjdHfpcnT/APeD5lAMPdzeBW78aNxkovsqus3faycis
         pxcw==
X-Forwarded-Encrypted: i=1; AL+hErHrmQo79Wn0kH2qdGRTm7yRCU0po3J33M5STOWMspXLn4Yh4JB71bxVVcrZpra6ziHzXPN64w3NP4o8VVXDoS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGudeH63LvJIjKpPNeqNVUNJPqUN0G8+RuTjcCaEIkxwn9JiQO5
	OJjHqFmHGrztK5xvxUN29qm6gfcGE1L1BmxXZu64YTB3tQDVdhTSMcgfjw8CIrc+p9U=
X-Gm-Gg: AZFdTZfdtGIOboyMlpMa2NnHLNgDrz/hdASlUi2v2l4QaMkfGEjxu4xdMt2+uL3q0Hf
	0+2SiF/3fs1RCfPWk98RtqmqlQxhnXUkIor/rhEWEAM4n3cj6wu2UkZI+KDPGsJql3cNCPFQFg7
	nZoxDcTzKsAwzGbrbyfkwkRmWYJQU3ALvIP2qVxDvntMs7S3S7/clbZakX+1lKEzmvGe3vXsfP6
	rKwoAGhwf3up8wUo8RFVv7vUkn3hvxmi+gZLNXCpSd8T2QY7d3l7jfl0nrq3yTBUzQsN1+qZOI4
	OaoXT2mXm1KnyM79V/smBDAycBymAsNFbQPKGx+Zc5boLk6DINH8v0eKT6UA+ltqXeG/D1u0dxA
	qxlnn+OvEeAF3OmCNYl6wtQgnBbCY3xuhWScdma3B6rvoDnOzh49ah3jLQg4dnt920VPV49YK0M
	g9+5HzJJDuOG1C+csKkPhV1wR0DpGzOX6qjMmEohMt5KLqHe0hnuDYVhEVojI5U09fLQs/VzY8d
	0dvX9jWNdpkJXJ2t72+UU2pi8u9veOEtibcDghd09a2O7/+2dyuaNsDQOmOU+A0LVkA/l3kGisa
	6GmGKHqp+wqMhK5ShymAAos9bq87861ZWscdqGwusg94hlmtJdHiJTXTC2kfaUOwn8VliylqrSs
	1jJ6taLJlxZCGtoZqlRX9CGXMkcjfk6dBGDzM4u58Sn930FC9XHFJpjmhzTNlDOBFqBFlVIzw76
	tzoDs5lh//bIiGwvrrabf68ipNLBJcSItb0QvUG8AR2zDHXtyi2kN5v4x9eaO5Bx2w4XnFQOi0f
	v4CAaf/ogRfzUVwMop8dAlGsku262McOozE/D0C2A/0YA==
X-Received: by 2002:a05:6000:612:b0:4ea:2b86:794 with SMTP id ffacd0b85a97d-4ea5e7a2820mr589405f8f.53.1797363865383;
        Tue, 15 Dec 2026 11:44:25 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm594030f8f.19.2026.12.15.11.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:24 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:22 +0000
Message-ID: <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 2/4] netconsole: show the console of a target in
 configfs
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

The console of a target is called netcons_<index>. One needs to know the
index to find the target in /proc/consoles, or to set the loglevel of
its console once the per-console loglevel series [0] gives each console
a directory in /sys/class/console.

Let's a read-only console_name attribute to each target, which shows the
name as /proc/consoles does:

    # cat /sys/kernel/config/netconsole/target_beta/console_name
    netcons_1

The name is chosen when the target is created and stays the same for
as long as the target exists, so it can be read before the target is
enabled.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 54b70ff256c6..d208c6dd47d5 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -1011,6 +1011,13 @@ static ssize_t transmit_errors_show(struct config_item *item, char *buf)
 	return sysfs_emit(buf, "%llu\n", xmit_drop_count + enomem_count);
 }
 
+static ssize_t console_name_show(struct config_item *item, char *buf)
+{
+	struct console *con = &to_target(item)->console;
+
+	return sysfs_emit(buf, "%s%d\n", con->name, con->index);
+}
+
 static ssize_t ratelimit_interval_ms_show(struct config_item *item, char *buf)
 {
 	struct netconsole_target *nt = to_target(item);
@@ -1796,6 +1803,7 @@ CONFIGFS_ATTR(, release);
 CONFIGFS_ATTR_RO(, transmit_errors);
 CONFIGFS_ATTR(, ratelimit_interval_ms);
 CONFIGFS_ATTR(, ratelimit_burst);
+CONFIGFS_ATTR_RO(, console_name);
 
 static struct configfs_attribute *netconsole_target_attrs[] = {
 	&attr_enabled,
@@ -1811,6 +1819,7 @@ static struct configfs_attribute *netconsole_target_attrs[] = {
 	&attr_transmit_errors,
 	&attr_ratelimit_interval_ms,
 	&attr_ratelimit_burst,
+	&attr_console_name,
 	NULL,
 };
 
-- 
2.56.1

