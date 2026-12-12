Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107825;
	b=1AArqRzojq7/sGY2LkjdbrnvR4d8rA/K6FJ+XPG+tRAs54swpx3wCtkXIU5+ch4cY9aJ
	 fLZS40AU1YXD3r9nH96zv96RKTQvWA5GKUhceiMZ8yV3kKTVLA9oQ/OJ+ApFf5ZwRfd4U
	 HdwxhMsrcEbS6Nj4GiLm8GXGaKv35DVJE3DPuckbX8QvwmfIYY2473iS9Lqf48sZMKJV4
	 ZT5jyVNhA/vtexJinjlFCVWou+qQC4A1a3uZeMdpGHNSsIX44bU7C9Dvuaeuqd0HVDQkW
	 Td8tTjVk2PT+yat08bDozu9oVqTFYJSaSyEHxL4nDCaBEz0i8YZf0DMcjcvq2iNim+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KFxljrX2dl3vpU8PD66nHGX9w9oNM4DGXE5kzNHbVZY=;
	b=l1d3ItcKW6Hm/QzzN5xY2OKrm1p/LPKyAcWcR0BC0aRCjSwB0ZAgWZ+mZUTXeufRze1F
	 gRkJ8W/IbZ40EGTNGqJzCuULDMirWYpyrfmljZ7aVOENuq2BNOt8xjIXQ80DYOuQrR0Ou
	 onPj0BPcieb/+HHLHYCUDJpg/G1xFDLq7pFask7q53uinHv2zgFazJjIVTlFD3LEeopNP
	 niJViVIPFuOxTbKOu7Zjth8h0sZIrODrDQvh2qVeHXMxKgn4OUski355EqWdsrdjf736t
	 CvXT8T7DvXe55nhg6xe3+/8bSwV1rC/whIkIMSUjFVID6fhPOdbQLpuXNGxFH7ozsOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tN6D7lYq;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62A6606A31D
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 20:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tN6D7lYq
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso10738425e9.0
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 12:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797107823; x=1797712623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFxljrX2dl3vpU8PD66nHGX9w9oNM4DGXE5kzNHbVZY=;
        b=tN6D7lYqui6a1hpMBE4n5qpfyS5Kdwk9y0oXLpqkt6p0JSSQH2isZIeeBLOdN4mWOq
         d+3NJr9V3pJaU8kxzuJ/6cUlZqnUU7uU/ufbLgcmpkXKuyYSKE/ql94IuiLG4RUr97uE
         emv4U5kYuG//a3FTq8bOcf1Nzf4Sz8InbBh0R99GbzXrdYrXbqVk/vXEq7mhscZ2FRGJ
         ixdnaEqg5aX8+QHDzKvFfvr630cpL7L50T7dt/p7XTZQh3J2hwPAkIjh2lp+zAuRRGjE
         7OpetmUtViXVj4CLN/eO/vY2Jgt2oMpf6++MGU3IJer1cAlmfvXYDzOI/3yCPhpNYDx/
         jLFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797107823; x=1797712623;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFxljrX2dl3vpU8PD66nHGX9w9oNM4DGXE5kzNHbVZY=;
        b=hWRRmkZKUOu3Za2XWL8BIa21uV4/FbJudStQ3NGM7dOwnPRw5Hc55BI5sl6Gx8BAiB
         BNBrfKG3PhbspBDlZbh2BLa9jIpx7v8a0BCjxomeorjBgtDN/Aw+sNVG8FDg9xrdlr9f
         gT+bU0jPvn/2Yn5WWobetthRNjHwTfSg1/1OhIihDawlreN5JMaKckYQX/Tzc6D7mFIq
         99OB/vfV1qjnQ3RZMAD2jyPZL2XQAzBjUv6/4Ci6KuK6GYFsDzag9hX7hvtAJh9KXFoW
         2EUh/U9RjX4i7QJfA617dyneXm9Wacq3uvK92YSbPlN7KtpoWvn/Ipg9C0szY7DbChjA
         6F3g==
X-Forwarded-Encrypted: i=1; AL+hErG+IoABDyur9kRjHW4Fut6mBbpbLkFoh4hmdK6tZ8UIJPdGFTI53fk1RsAaPcg+lg04BGT8/zGGGupTa1XZqlA=@vger.kernel.org
X-Gm-Message-State: APuU4Z86R/k8QyC/e5v2kjZ9b2Rav1O5jPAYiMue/8GPEZpkJmrRDzoU
	zBvC2OyntZK6qcgf9a/FO/vjjcsDX+2joaLqt8t4LjzFzIg8VhslvUdQ
X-Gm-Gg: AZFdTZcH6OWOdMj/J4nM03utOOxkB3wGVgyCCZIH8niwCWvRq5oK4vFGwPlGtq+7O3n
	DeqNkelRC/smBDQ0kAVYsSlZqOGbMXQtaWvvBOFaKnH4iwR5ztgXOSp4Ch4/p8qHFrl5kLDuoMG
	tABvJqUjyIgXdSaxM7zP8x9Hz929ajUWyh3bSJYJSfVCPGClvs1JGLNTK4k/Ut2qhSevaN4lREx
	/Nk0WRrc/+I9VrA/CeKU9UI2qtDgeRnA70GFr4G4hHsrFLdXxHuOhEWMxa968XUpX2mtebqai8W
	ABah1G5s+kjoRdNGrIjZH+d6OM0qWXU4ZwyBBX4vqjYTckSSR16zYdOYvJQq5xElRLz+G9Kv3xN
	ig9XDkbCfH+JFjmdkbsdcXBnwfYwKz80wYi2+kwauMRMbUlqU7HwelNnpvJAG5Ign3oT0ywAp83
	+oUsBnUrhJ1wg+GuANFRW/tVZQhjwKMQnfVVsnK0CIO2twVtQOIyj6fIOmnYcYZZhYk/V4je2Zu
	QYBIR9zHzNPGkBtpfkEvy0xUNsRoYX4wlbEG7CiyEZBow+Wp93PZM62xp8JZuay3ULEbjzMeJ2b
	yTh3MnjcUSplL/byMvsCOR/HQaPBegCizwc/jvh3DFZksSWx0ZlQCJoqDFqqX8kQbIhlXCAMJMJ
	qJeo=
X-Received: by 2002:a05:600c:a5a6:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bc31993405mr46449215e9.17.1797107822807;
        Sat, 12 Dec 2026 12:37:02 -0800 (PST)
Received: from ?IPV6:2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f? ([2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61c3639ebsm538362f8f.56.2026.12.12.12.37.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:37:02 -0800 (PST)
Message-ID: <5b935da7-b131-4488-abde-28fd49181ffc@gmail.com>
Date: Sat, 12 Dec 2026 21:37:00 +0100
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
Subject: Re: [PATCH v10 04/14] futex: Introduce futex_get_robust_lists() and
 futex_sched_data::robust_lists
To: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>,
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Darren Hart <dvhart@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>,
 Arnd Bergmann <arnd@arndb.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>,
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-dev@igalia.com,
 libc-coord@lists.openwall.com
References: <20261211-tonyk-robust_futex-v10-0-b67ace9ff926@igalia.com>
 <20261211-tonyk-robust_futex-v10-4-b67ace9ff926@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261211-tonyk-robust_futex-v10-4-b67ace9ff926@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 1:27 PM, André Almeida wrote:
> Add a new field robust_lists to struct futex_sched_data. This field stores
> a pointer to an array of robust list head pointers, to support multi-lists
> per task.
> 
> Create futex_get_robust_lists() to get the robust_lists pointer. If the
> list is not yet allocated, try to allocate it. The caller is responsible
> for checking if the allocation failed and if it's a NULL pointer.
> 
> futex_sched_data::robust_lists has two reserved indexes:
> `FUTEX_ROBUST_LIST2_NATIVE_IDX` to store the robust list head pointer for
> the current syscall set_robust_list() and `FUTEX_ROBUST_LIST2_COMPAT_IDX`
> for the compat entry point head pointer. Those elements will be used to
> replace futex_sched_data::{robust_list, robust_list32}.
> 
> futex_sched_data::robust_lists will be freed in a following commit.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   include/linux/futex_types.h |  2 ++
>   kernel/futex/core.c         | 15 +++++++++++++++
>   kernel/futex/futex.h        |  8 ++++++++
>   3 files changed, 25 insertions(+)
> 
> diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
> index c2fff39d4072..3584c59849eb 100644
> --- a/include/linux/futex_types.h
> +++ b/include/linux/futex_types.h
> @@ -14,6 +14,7 @@ struct robust_list_head;
>    * struct futex_sched_data - Futex related per task data
>    * @robust_list:	User space registered robust list pointer
>    * @robust_list32:	User space registered robust list pointer for compat tasks
> + * @robust_lists:	List of robust lists heads
>    * @pi_state_list:	List head for Priority Inheritance (PI) state management
>    * @pi_state_cache:	Pointer to cache one PI state object per task
>    * @exit_mutex:		Mutex for serializing exit
> @@ -24,6 +25,7 @@ struct futex_sched_data {
>   #ifdef CONFIG_64BIT
>   	struct robust_list_head32 __user *robust_list32;
>   #endif
> +	uintptr_t __rcu				*robust_lists;
>   	struct list_head			pi_state_list;
>   	struct futex_pi_state			*pi_state_cache;
>   	struct mutex				exit_mutex;
> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
> index c3e27416735e..bc89474e179e 100644
> --- a/kernel/futex/core.c
> +++ b/kernel/futex/core.c
> @@ -1124,6 +1124,21 @@ static int handle_futex_death(u32 __user *uaddr, struct task_struct *curr,
>   	return 0;
>   }
>   
> +uintptr_t *futex_get_robust_lists(void)
> +{
> +	uintptr_t *rl = READ_ONCE(current->futex.robust_lists);

Sparse complains about this, and also about patch 5 in exit_robust_lists.

> +
> +	if (rl)
> +		return rl;
> +
> +	rl = kcalloc(FUTEX_ROBUST_LIST2_MAX_IDX, sizeof(*rl), GFP_KERNEL);
> +	if (!rl)
> +		return NULL;
> +
> +	rcu_assign_pointer(current->futex.robust_lists, rl);
> +	return rl;
> +}
> +
>   /*
>    * Fetch a robust-list pointer. Bit 0 signals PI futexes:
>    */
> diff --git a/kernel/futex/futex.h b/kernel/futex/futex.h
> index f00f0863ed44..bd552a1ce5f6 100644
> --- a/kernel/futex/futex.h
> +++ b/kernel/futex/futex.h
> @@ -43,6 +43,12 @@
>   #define FLAGS_ROBUST_UNLOCK	0x0400
>   #define FLAGS_ROBUST_LIST32	0x0800
>   
> +#define FUTEX_ROBUST_LIST2_NATIVE_IDX	0
> +#define FUTEX_ROBUST_LIST2_COMPAT_IDX	1
> +#define FUTEX_ROBUST_LIST2_IDX		2
> +#define FUTEX_ROBUST_LIST2_PER_USER	8
> +#define FUTEX_ROBUST_LIST2_MAX_IDX	(FUTEX_ROBUST_LIST2_IDX + FUTEX_ROBUST_LIST2_PER_USER)
> +
>   /* FUTEX_ to FLAGS_ */
>   static inline unsigned int futex_to_flags(unsigned int op)
>   {
> @@ -478,4 +484,6 @@ extern int futex_lock_pi(u32 __user *uaddr, unsigned int flags, ktime_t *time, i
>   
>   bool futex_robust_list_clear_pending(void __user *pop, unsigned int flags);
>   
> +uintptr_t *futex_get_robust_lists(void);
> +
>   #endif /* _FUTEX_H */
> 

