Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622270;
	b=h+/Zn8WDxVt6C9rEvSmiWhppSweQ+QFrXIDIp5icOQwrG6cLldH8seNUoCECb/ugID4x
	 f74veuD7uDQdMCOzG/48/uWa7MqhR6TTNBSG6Y6Zfk9FqIFDlw3aIPMgbIiCiM+D6BrUK
	 okva2XNy/O8E2RXhgO6PB46/b/LgHlHYN3lG9/66hTHb2SruPF4xri29v+HIDJqh+e3Mb
	 BmOgTkmUxFpX0RXNYBjdBntZuP1CgyKLaVwaQKptfctSu0r+Th1zigCpaXldbuLH6bzf4
	 WHtF1kxVuJqVmeJcBFASEi6MsjD5EEGq427ICXM8znOdS3WhTxgJHwnPB7kSJBV/cHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622270;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W12SOsHaTtTlvA5BPdV6NCBpWsAgxayeGBJqIsksFX8=;
	b=jFgrAfC2ruHpxtzhgYCslbP1EWs+cBGRulUi9ArqJJEQ06Ad7qedPFKZy31h/e/01pUJ
	 Omuu4DgEQZBHPNWt3HUbYQ1kGTk5GJFTCwb9x990L8JgBHDKDTMlz4z10u2+tZAft9qk6
	 6MjNjMrPSGtgYIEPpPjjKabVbonB/WDiGrZwx5fE5bUzGi0aEz7MyeyobeKbYznxI9CqQ
	 1yg6yuUE2cHzL1+KqKPNnxKL2DB762ERVxsxdkRV6AiYWEEgbzVkmI7Yv4e1vJqUMkUgC
	 9/RMnVBnFUGbYnR/A/jj9rh+pvtLiDcPwuTF2t5CuyI/4yXS765aVjJp8LxOEExP+IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UdJ6WB3G;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=J5GGLjkm;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2235606A335
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2235606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UdJ6WB3G;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=J5GGLjkm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622268;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W12SOsHaTtTlvA5BPdV6NCBpWsAgxayeGBJqIsksFX8=;
	b=UdJ6WB3G+vQr98ZNJTbxgg+WnF4+ia0hcQHJk0SiUIbW0X09Y+kchthoNbe5hwV8eFxMBh
	2bGEG6kNAkfvBufpxWjQ6pT8AotQao1KOubNJkMfrqNEyWPptcufVRQwwEzAEIRBzg4TxS
	S0KFvDj+6NHBZ0Gji4KhbTRz7uMqX/k=
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-395-MzjFpiSEP6ajnbZ8KN03Tg-1; Wed, 30 Dec 2026 09:17:46 +0000
X-MC-Unique: MzjFpiSEP6ajnbZ8KN03Tg-1
X-Mimecast-MFC-AGG-ID: MzjFpiSEP6ajnbZ8KN03Tg_1798622266
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so6149730a91.3
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 01:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622266; x=1799227066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W12SOsHaTtTlvA5BPdV6NCBpWsAgxayeGBJqIsksFX8=;
        b=J5GGLjkmIncNJ5Z2xFf/V6QgQ9lrNGG6o2l/rV6BV4CphHxHQkDLDFG0/G+adv21WK
         P/i9BwkBy8sC+xLsmlNhzvxZP+oL6PTERA8ElokHDh4G6gH9tpFP0Z/9LaaTt/ByEVja
         QXQOPq7sCeMo7Pg/eqzNtWYfBH3L19OpR9neyKs766lExDAyeyx47i0AVlAJlujLwJ0+
         8m4yTz2qVMNE4/fA4QiqUwoaV/RILqYhMV6bf8+O7kRrOCM4egRlbbd7tJ9Nk/lMQM9y
         ARdZj86RpzrHOjCX6WiJ7g8nhzQfzonP/jnEGqy+hB8sSFW9FQdkyFbZCDrMuu5wSMiq
         xGMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622266; x=1799227066;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W12SOsHaTtTlvA5BPdV6NCBpWsAgxayeGBJqIsksFX8=;
        b=esJg7KtBf+Bu+qx+uSVx+HnRZnjvupoja62aAtzyHW1ZowzvVIvapQHeHuWJFg+WTN
         fO3S4qRn/0uzfjanAmWrUPCDHZHMdre8HLXU83d4fzPJ4VruV6WUzz9niw3wWV5ypk/y
         F9Y7GQXXifN3+nb7uDm5Bx1llfDBUqITb9SutErXFK8QDBeVMsGm1f2h2OA+Ep6S2tvB
         C7XxvRGtvdlSzUBxkWCB89KMXkBo9IGj2G0xHplT3n5SwcCO+9rvmhemEsdTWUTE6XCc
         fFwruMZxISgcllWiBCT7owp1ZZz4B98rz8TIVhhvMzbru9LFKbq4LAc32MKA7CpHl0/R
         tFKw==
X-Forwarded-Encrypted: i=1; AL+hErETt/gqzUD4bdlHq2vgc1UAf3yN63t5FEBYzkL8uluT3DlVBqNoIGNKZc7vLacKtya+m60/80kV5o9VO/4Mt7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEkWxkoRAhRnyO6cpqwssWfDMhx7wQvrpA87vaXjskPN7SC3Wt
	3nnrlH4yaGUYR2qST69M9EWR/kIvLciVxKX5m/+kt63SfbgnuFNL4XMROZr1aY6Hu0QGFVEBvwe
	FCBV5AqhQynpKlemC7svjOOXzlk8Hw5ubiPxbXqo0yKyte6VAj2BEEeBm7LkE3vFPrz/+SA==
X-Gm-Gg: AZFdTZfjOcR1PjYF3jdS1MEn+619/KMeGg+kBSKyw9SQ3eRIGluVa0SD0uYgO56obGQ
	fqQrCr80da4HLAoW575p8mKzWCr16ZOoMweCTHmfTjfnQEiaBJ5CEGLOPNgghOI9slxrnH0aPeG
	opAuwStt44GLttvxy04jS0omYJuyCdX1coKYGoVWIFg06lls7QIHtL4pP8CCyDeNGxwcE8vduvX
	Ho/GR8K3qRio/k+SsUEiojGObwGgcc0yRdiEXUMkhDg4F0suvD085U9f7CnVhuTxcMPYS7+JSz2
	0KRSQ2d4h7gbL1PRQNw+V1MPSjOBiSCB3/UgG6ypzmZbOOlzz966u4pBF53h/8sBUD7jnkYYe6T
	eay8XqoJ7IlvAgTYEixPyHyDDZSuGEF6MqWychSfrrbpBLgkzSRFyQC/9Cz6ZuvCzZ2F5ElvnvQ
	3W62mw0/HdkOMt/QYNKhgqI1DI2uHJ+jP5TLnwah3huyERhmRgNsX8C2Y=
X-Received: by 2002:a17:90b:3bcb:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3bbbb7d1171mr21314522a91.67.1798622265730;
        Wed, 30 Dec 2026 01:17:45 -0800 (PST)
X-Received: by 2002:a17:90b:3bcb:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3bbbb7d1171mr21314493a91.67.1798622265176;
        Wed, 30 Dec 2026 01:17:45 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm8718479a91.7.2026.12.30.01.17.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:17:44 -0800 (PST)
Message-ID: <9576ccdf-e2c3-41e3-a0b1-0cf5a92ad2ea@redhat.com>
Date: Wed, 30 Dec 2026 14:47:34 +0530
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/8] liveupdate: expose incoming session state in sysfs
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <9f058b8bf37126f1a03153092c28f2e90364821a.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <9f058b8bf37126f1a03153092c28f2e90364821a.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> At Meta, we want to use live update to upgrade hypervisors in place and
> preserve service fd stores across systemctl kexec. Our kernel rollout
> stops automatically when host health checks fail, and it needs to stop
> if the new kernel can't give back state that a VMM or service handed
> over.
> 
> Today only the process that opens /dev/liveupdate learns whether the
> incoming sessions could be deserialised. Opening /dev/liveupdate to
> check would itself trigger deserialisation on the first open and can get
> in the way of the real restorer because the device is exclusive-open.
> The collector polls procfs and sysfs, so it needs a result it can read
> after the event.
> 
> Expose the incoming deserialisation state as
> /sys/kernel/liveupdate/incoming/state, so a collector can stop the
> rollout on state=failed.
> 
> LUO has no sysfs directory yet, so this adds /sys/kernel/liveupdate in
> its own file, luo_sysfs.c. incoming/ is a kobject of its own rather than
> an attribute group, so that the next patch can add directories below it.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  .../ABI/testing/sysfs-kernel-liveupdate       | 22 +++++++
>  MAINTAINERS                                   |  1 +
>  kernel/liveupdate/Makefile                    |  2 +
>  kernel/liveupdate/luo_core.c                  | 11 +++-
>  kernel/liveupdate/luo_internal.h              | 30 +++++++++
>  kernel/liveupdate/luo_session.c               |  3 +
>  kernel/liveupdate/luo_sysfs.c                 | 65 +++++++++++++++++++
>  7 files changed, 132 insertions(+), 2 deletions(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
>  create mode 100644 kernel/liveupdate/luo_sysfs.c
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> new file mode 100644
> index 000000000000..1e01b9daebb0
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -0,0 +1,22 @@
> +What:		/sys/kernel/liveupdate/incoming/
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:
> +		Incoming Live Update Orchestrator (LUO) state.
> +		Present when live update is enabled. Each attribute is read
> +		independently.
> +Users:		system monitoring
> +
> +What:		/sys/kernel/liveupdate/incoming/state
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Status of incoming LUO sessions:
> +
> +		- "none": No sessions were handed over.
> +		- "pending": Deserialization has not finished. It starts on
> +		  the first open of /dev/liveupdate.
> +		- "deserialized": The sessions can be retrieved.
> +		- "failed": Deserialization failed. Opening /dev/liveupdate
> +		  returns -EIO.
> +Users:		system monitoring
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bbd8d7748bd7..875e1f32d5e7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -15546,6 +15546,7 @@ L:	linux-kernel@vger.kernel.org
>  S:	Maintained
>  C:	irc://irc.oftc.net/liveupdate
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
> +F:	Documentation/ABI/testing/sysfs-kernel-liveupdate
>  F:	Documentation/core-api/liveupdate.rst
>  F:	Documentation/mm/memfd_preservation.rst
>  F:	Documentation/userspace-api/liveupdate.rst
> diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
> index b73e19587f7f..9e339f70cdcc 100644
> --- a/kernel/liveupdate/Makefile
> +++ b/kernel/liveupdate/Makefile
> @@ -14,4 +14,6 @@ luo-y :=								\
>  		luo_flb.o						\
>  		luo_session.o
>  
> +luo-$(CONFIG_SYSFS)			+= luo_sysfs.o
> +
>  obj-$(CONFIG_LIVEUPDATE)		+= luo.o
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 34422b81beaf..27289ad969d2 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -75,6 +75,8 @@ static struct {
>   */
>  DECLARE_RWSEM(luo_register_rwlock);
>  
> +struct luo_incoming luo_incoming;
> +
>  static int __init early_liveupdate_param(char *buf)
>  {
>  	return kstrtobool(buf, &luo_global.enabled);
> @@ -198,10 +200,15 @@ static int __init luo_late_startup(void)
>  		return 0;
>  
>  	err = luo_state_setup();
> -	if (err)
> +	if (err) {
>  		luo_global.enabled = false;
> +		return err;
> +	}
>  
> -	return err;
> +	if (luo_sysfs_init())
> +		pr_warn("failed to create /sys/kernel/liveupdate\n");
> +
> +	return 0;
>  }
>  late_initcall(luo_late_startup);
>  
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index 6c034be2d390..7022854febda 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -77,6 +77,30 @@ struct luo_session {
>  
>  extern struct rw_semaphore luo_register_rwlock;
>  
> +/**
> + * enum luo_incoming_state - Deserialization state of incoming sessions
> + * @LUO_INCOMING_NONE: No incoming sessions.
> + * @LUO_INCOMING_PENDING: Deserialization has not finished.
> + * @LUO_INCOMING_DESERIALIZED: Sessions are ready to retrieve.
> + * @LUO_INCOMING_FAILED: Deserialization failed.
> + */
> +enum luo_incoming_state {
> +	LUO_INCOMING_NONE,
> +	LUO_INCOMING_PENDING,
> +	LUO_INCOMING_DESERIALIZED,
> +	LUO_INCOMING_FAILED,
> +};
> +
> +/**
> + * struct luo_incoming - Incoming session state
> + * @state: Deserialization state.
> + */
> +struct luo_incoming {
> +	enum luo_incoming_state state;
> +};
> +
> +extern struct luo_incoming luo_incoming;
> +
>  static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
>  {
>  	struct luo_session *session;
> @@ -123,6 +147,12 @@ int __init luo_flb_setup_outgoing(u64 *flbs_pa);
>  void __init luo_flb_setup_incoming(u64 flbs_pa);
>  void luo_flb_serialize(void);
>  
> +#ifdef CONFIG_SYSFS
> +int luo_sysfs_init(void);
> +#else
> +static inline int luo_sysfs_init(void) { return 0; }
> +#endif
> +
>  #ifdef CONFIG_LIVEUPDATE_TEST
>  void liveupdate_test_register(struct liveupdate_file_handler *fh);
>  #else
> diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
> index 6ea2d3d36f70..d4e895cdbae9 100644
> --- a/kernel/liveupdate/luo_session.c
> +++ b/kernel/liveupdate/luo_session.c
> @@ -547,6 +547,7 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
>  		return err;
>  
>  	sh->active = true;
> +	luo_incoming.state = LUO_INCOMING_PENDING;
>  	return 0;
>  }
>  
> @@ -624,12 +625,14 @@ int luo_session_deserialize(void)
>  	}
>  
>  	kho_block_set_destroy(&sh->block_set);
> +	WRITE_ONCE(luo_incoming.state, LUO_INCOMING_DESERIALIZED);
>  
>  	return 0;
>  
>  save_err:
>  	kho_block_set_destroy(&sh->block_set);
>  	saved_err = err;
> +	WRITE_ONCE(luo_incoming.state, LUO_INCOMING_FAILED);
>  	return err;
>  }
>  
> diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
> new file mode 100644
> index 000000000000..87b423ac8c2b
> --- /dev/null
> +++ b/kernel/liveupdate/luo_sysfs.c
> @@ -0,0 +1,65 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +#include <linux/errno.h>
> +#include <linux/init.h>
> +#include <linux/kobject.h>
> +#include <linux/sysfs.h>
> +#include "luo_internal.h"
> +
> +static const char * const luo_incoming_state_names[] = {
> +	[LUO_INCOMING_NONE]		= "none",
> +	[LUO_INCOMING_PENDING]		= "pending",
> +	[LUO_INCOMING_DESERIALIZED]	= "deserialized",
> +	[LUO_INCOMING_FAILED]		= "failed",
> +};
> +
> +static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
> +			  char *buf)
> +{
> +	enum luo_incoming_state state = READ_ONCE(luo_incoming.state);
> +
> +	return sysfs_emit(buf, "%s\n", luo_incoming_state_names[state]);
> +}
> +static struct kobj_attribute state_attr = __ATTR_RO(state);
> +
> +static struct attribute *incoming_attrs[] = {
> +	&state_attr.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group incoming_group = {
> +	.attrs	= incoming_attrs,
> +};
> +
> +static const struct attribute_group *incoming_groups[] = {
> +	&incoming_group,
> +	NULL
> +};
> +
> +int __init luo_sysfs_init(void)
> +{
> +	struct kobject *luo_kobj, *incoming_kobj;
> +	int err;
> +
> +	luo_kobj = kobject_create_and_add("liveupdate", kernel_kobj);
> +	if (!luo_kobj)
> +		return -ENOMEM;
> +
> +	incoming_kobj = kobject_create_and_add("incoming", luo_kobj);
> +	if (!incoming_kobj) {
> +		err = -ENOMEM;
> +		goto err_put_luo;
> +	}
> +
> +	err = sysfs_create_groups(incoming_kobj, incoming_groups);
> +	if (err)
> +		goto err_put_incoming;
> +
> +	return 0;
> +
> +err_put_incoming:
> +	kobject_put(incoming_kobj);
> +err_put_luo:
> +	kobject_put(luo_kobj);
> +	return err;
> +}

-- 
Regards,
Mukesh Pilaniya

