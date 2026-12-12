Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107673;
	b=nKWVeh4N+OLTW594zSizjb0xbvhVK/AOojwQ7TYx/7EQb/LK0TEHIRglTaAlALTEEFYT
	 kLNldofrz0dauxkGpu4+JEN6+VADcNZuJL6HdeAPxgE5V2pr3pnLctMBxSmlf/01pcaZf
	 Gz/BZvb8D7xTm2kfJyoFeyLbfxUGOvTpsO1Esc9ExWDIwt9XdhyaMBVDL4FJKQRzRxIcw
	 CKWZF0ZRCKCL+laIxj6m0Lo6ewUfQH7GrXwiCkmeDv+4ME1oIAEpVbyYY/KiLwZR82gck
	 RwOIWND9nrst8l8sXiuJKbCbNIpFlMx+2xHozYMdUGFJolJC1jRsJt+5F211EDVwa2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+RjDauUtnaW7NLBdXpAIkpk3nGGuDmoWCxh0LkT7OYE=;
	b=jgYjeJg3kl/SC8eZOXZXdjdqp+k0kaPOnR8SBKPI9+03rynvbyC3Cd4tj0X2L0aLsq6k
	 rv5YaAJ+LfDUPewcsYkgXRxDW+woRBsT4iMgAOPW3hfTa2ulebbP4ucuCxMggExYilEVA
	 PBGXXrelzirg91mNlPmrKrNq6MRMOAhdFa/dh48N8dcUCWs75i/nlXpvc1oOLJFpngUEX
	 HK517TPMQkhHohDWL0b1vZjufZ+eZwMO3hrbLUiM36JOpQQDwapjlQaeF0cyHphThwdEA
	 FJPZeCC4xlkVO4mUzCoj73dchW2JjOatUJkEomm1HADhC6u/EgvFmUGMfAgiH5zcD6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDbXDfrw;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D597606A325
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 20:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D597606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDbXDfrw
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dee593f18so1547243f8f.3
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 12:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797107672; x=1797712472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+RjDauUtnaW7NLBdXpAIkpk3nGGuDmoWCxh0LkT7OYE=;
        b=JDbXDfrwOBdkKZksuQzBCl5D336Yle9dUUoA++Ka9x+qTkRPzWLfmJcAZr/1S9aFJE
         rHlxRN1MFaZAiXv2e77LFgR0cuEyQMT/EQCel6H3WgcpjaN6WdDp0xYDjwEB0RIhqi6B
         Gz8eN15F13jXybOliHgeYf2OG/1YJim9TzRpmrc9isNC1cUH985sJSrZvyDlnckbD5iP
         2QDJksARwsTVw8KGXGaaLQBk8dehCR3hD8X/Ozgk7zB4gsEAINyohxopZODsGiKdWP2A
         IhlaFaW+9ZXgWKSze24kdbsfxIprh6K+mq1uS7Bt8nx1kLz91BrpJgNcnjP3xDhMx2pc
         4XGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797107672; x=1797712472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+RjDauUtnaW7NLBdXpAIkpk3nGGuDmoWCxh0LkT7OYE=;
        b=H6VXOC4Yo7Uu3RH7337dGaQJjN7sWtKqqXpwS+vNem+kua5sAsPFaAtMqwu7Tfo6ro
         s/1a0s6+6sXjU0wFyYPdWHybv9NBVq/mPRlWZSFz42VoYmisjpZdj4t1F0jIG4tnGJdl
         QvJ3O1i9kfbB6Nh3RGz+xIejmOLFOmXXO7MO22BLIYIvIqiAggOnbbSZZI7z9dg7GDeo
         aNbOwMByy2X+uOpHc3oFCWz7XJM5MtePWXT+FwZ3qw9ENe1m9s9q3Gug2kQplGwrl9CJ
         v8cVOyYXU8qXV/4j6Z/CXl9Ou581pFMt1D4kjTJs14WuLHUG+Tmb4MVsn/8zOQw6KOTI
         oD7w==
X-Forwarded-Encrypted: i=1; AL+hErEeyQLkIfZKjNfAyu+wv/YwK55Y1XF+ZOQwpHDPZIsa74Q1JfHMlfld0HvR8q+xjwD+A/N8eVY1Hu1ahwRQI7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGmGT5GKHIKX7fMEcnMtFlBFY1y7FcPqrCmOxLLtoI8ZVr8NHt
	jDwxjblq62BBvsoL5zRHdSrMfkzMen8eQ69/SJoGqhXw6/7SxpL6xj3L
X-Gm-Gg: AZFdTZefcSJJiyTPFvWue99Smc5ndMg2lL5k79jyJleASbunwnx6swydCfTwd98RpsF
	jsLGk/ryPPvMpHbNjShQnCTs5EGhcPX0kc/Hl0PrnIYULV3wqamojpvsW4M2CXjE1K1bClFOEzg
	mpBPFxELKaz47Z5WrDPUxbFNeAeyWa5ifkalfNhPZ9y5xXRrQv2MwiGg4mlhm1GT1NrIWzwxl8g
	w+bSEsATPzISPgOVWLVwSDhddI7o/D0Omzcs7UxwtRgxDsKhzZ2TA6o/fmlqwhg39tTcldXczHP
	UbvlK1NGckT8lc7gVE88jw2XZnwvzcBERBdVeW0yZBrJk1IBpqKg/9V3yFISRlq760mNco10JBB
	kxMgSaEosHIBaqnX74w1gXRKDGJXDZxaIkmAMhxtc4/wN2zOwI/1/re0dQ4FibYQs+wTtWNltkD
	UUriUIrlmTP9IqKMJZxgNtgNI7I1UI8+1NkcQrM6DrplO4UhWieZHEDv1rdRdVhNyz/AgTZIJ3M
	6lReGloupjtKk1PRjEA8lwebq3fEEw/OJUNwHNwrKg0mb1c9QtrGPo87caQ2l1koGppU34mRNfH
	Pj8EES23J9PEJky6mAokfCJ7bsNByjKxXg/7lv5tlOijCnT+sDeEvgWwBJuNYD2tZBEpmzucKlP
	Vyf8=
X-Received: by 2002:a05:6000:288c:b0:491:da8f:7276 with SMTP id ffacd0b85a97d-4e5588f29d4mr2965408f8f.26.1797107671406;
        Sat, 12 Dec 2026 12:34:31 -0800 (PST)
Received: from ?IPV6:2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f? ([2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61be93e31sm505232f8f.34.2026.12.12.12.34.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:34:31 -0800 (PST)
Message-ID: <ae007860-5645-4274-abea-f097b3409a16@gmail.com>
Date: Sat, 12 Dec 2026 21:34:28 +0100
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
Subject: Re: [PATCH v10 06/14] futex: Use the multi-robust list infrastructure
 for current syscalls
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
 <20261211-tonyk-robust_futex-v10-6-b67ace9ff926@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261211-tonyk-robust_futex-v10-6-b67ace9ff926@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 1:27 PM, André Almeida wrote:
> Use the multi-robust list infrastructure for the current system calls and
> drop robust_list and robust_list32 from struct futex_sched_data, relying
> solely on the robust_lists member. Make use of the reserved array positions
> for the current system call and the compat entry point.
> 
> For the robust_list_clear_pending() functions, walk the array of robust
> list heads checking which one, if any, matches the pop address.
> 
> Syscall set_robust_list() now can return -ENOMEM in case the allocation
> fails.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   include/linux/futex_types.h |  6 -----
>   kernel/futex/core.c         | 58 +++++++++++++++++++++++++++++++--------------
>   kernel/futex/syscalls.c     | 29 +++++++++++++++++++----
>   3 files changed, 65 insertions(+), 28 deletions(-)
> 
> diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
> index 3584c59849eb..760fc4e7b717 100644
> --- a/include/linux/futex_types.h
> +++ b/include/linux/futex_types.h
> @@ -12,8 +12,6 @@ struct robust_list_head;
>   
>   /**
>    * struct futex_sched_data - Futex related per task data
> - * @robust_list:	User space registered robust list pointer
> - * @robust_list32:	User space registered robust list pointer for compat tasks
>    * @robust_lists:	List of robust lists heads
>    * @pi_state_list:	List head for Priority Inheritance (PI) state management
>    * @pi_state_cache:	Pointer to cache one PI state object per task
> @@ -21,10 +19,6 @@ struct robust_list_head;
>    * @state:		Futex handling state to handle exit races correctly
>    */
>   struct futex_sched_data {
> -	struct robust_list_head __user		*robust_list;
> -#ifdef CONFIG_64BIT
> -	struct robust_list_head32 __user *robust_list32;
> -#endif
>   	uintptr_t __rcu				*robust_lists;
>   	struct list_head			pi_state_list;
>   	struct futex_pi_state			*pi_state_cache;
> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
> index 977f6cbe4ad7..11039baa838b 100644
> --- a/kernel/futex/core.c
> +++ b/kernel/futex/core.c
> @@ -1226,7 +1226,8 @@ static void exit_robust_list(struct task_struct *curr,
>   
>   static bool robust_list_clear_pending(unsigned long __user *pop)
>   {
> -	struct robust_list_head __user *head = current->futex.robust_list;
> +	uintptr_t *rl = current->futex.robust_lists;

Sparse complains about this.

> +	unsigned int i;
>   
>   	if (!put_user(0UL, pop))
>   		return true;
> @@ -1240,8 +1241,24 @@ static bool robust_list_clear_pending(unsigned long __user *pop)
>   	 * task exits.  Better a few stale futexes than corrupted memory. But
>   	 * that's mostly an academic exercise.
>   	 */
> -	if (pop == (unsigned long __user *)&head->list_op_pending)
> -		current->futex.robust_list = NULL;
> +	if (!rl)
> +		return false;
> +
> +	for (i = 0; i < FUTEX_ROBUST_LIST2_MAX_IDX; i++) {
> +		struct robust_list_head __user *head;
> +
> +		if (!rl[i] || rl[i] & FUTEX_ROBUST_LIST2_ENTRY_32BIT)

This can't ever match a head registered with the compat 
`set_robust_list`, no? I'd think this needs to use 
robust_list_entry_is_compat? (and I assume on the other loop, too)

> +			continue;
> +
> +		head = (struct robust_list_head __user *)
> +		       (rl[i] & FUTEX_ROBUST_LIST2_ENTRY_MASK);
> +
> +		if (pop == (unsigned long __user *)&head->list_op_pending) {
> +			WRITE_ONCE(rl[i], (uintptr_t) NULL);
> +			break;
> +		}
> +	}
> +
>   	return false;
>   }
>   
> @@ -1345,14 +1362,31 @@ static void exit_robust_list32(struct task_struct *curr,
>   
>   static bool robust_list_clear_pending32(u32 __user *pop)
>   {
> -	struct robust_list_head32 __user *head = current->futex.robust_list32;
> +	uintptr_t *rl = current->futex.robust_lists;

Sparse complains about this.

> +	unsigned int i;
>   
>   	if (!put_user(0U, pop))
>   		return true;
>   
>   	/* See comment in robust_list_clear_pending(). */
> -	if (pop == &head->list_op_pending)
> -		current->futex.robust_list32 = NULL;
> +	if (!rl)
> +		return false;
> +
> +	for (i = 0; i < FUTEX_ROBUST_LIST2_MAX_IDX; i++) {
> +		struct robust_list_head32 __user *head;
> +
> +		if (!rl[i] || !(rl[i] & FUTEX_ROBUST_LIST2_ENTRY_32BIT))

See above remark on loop in robust_list_clear_pending.

> +			continue;
> +
> +		head = (struct robust_list_head32 __user *)
> +		       (rl[i] & FUTEX_ROBUST_LIST2_ENTRY_MASK);
> +
> +		if (pop == (unsigned __user *)&head->list_op_pending) {
> +			WRITE_ONCE(rl[i], (uintptr_t) NULL);
> +			break;
> +		}
> +	}
> +
>   	return false;
>   }
>   #else
> @@ -1535,18 +1569,6 @@ static void futex_cleanup(struct task_struct *tsk)
>   	if (unlikely(tsk->futex.robust_lists))
>   		exit_robust_lists(tsk);
>   
> -	if (unlikely(tsk->futex.robust_list)) {
> -		exit_robust_list(tsk, tsk->futex.robust_list);
> -		tsk->futex.robust_list = NULL;
> -	}
> -
> -#ifdef CONFIG_64BIT
> -	if (unlikely(tsk->futex.robust_list32)) {
> -		exit_robust_list32(tsk, tsk->futex.robust_list32);
> -		tsk->futex.robust_list32 = NULL;
> -	}
> -#endif
> -
>   	if (unlikely(!list_empty(&tsk->futex.pi_state_list)))
>   		exit_pi_state_list(tsk);
>   }
> diff --git a/kernel/futex/syscalls.c b/kernel/futex/syscalls.c
> index 4a45bace75fc..495aad96c97b 100644
> --- a/kernel/futex/syscalls.c
> +++ b/kernel/futex/syscalls.c
> @@ -27,21 +27,38 @@
>    */
>   SYSCALL_DEFINE2(set_robust_list, struct robust_list_head __user *, head, size_t, len)
>   {
> +	uintptr_t *rl = futex_get_robust_lists();
> +
>   	/* The kernel knows only one size for now. */
>   	if (unlikely(len != sizeof(*head)))
>   		return -EINVAL;
>   
> -	current->futex.robust_list = head;
> +	if (!rl)
> +		return -ENOMEM;

glibc seems convinced this call can never fail; pthread_create.c in 
glibc appears to treat this as implying robust lists aren't supported at 
all. Then again I suppose this is probably academic given that I think 
the only way this can return ENOMEM ever is with either failslab or if 
the process is literally about to be SIGKILL-ed.

> +
> +	WRITE_ONCE(rl[FUTEX_ROBUST_LIST2_NATIVE_IDX], (uintptr_t)head);
>   	return 0;
>   }
>   
>   static inline void __user *futex_task_robust_list(struct task_struct *p, bool compat)
>   {
> +	uintptr_t *rl, head = 0;
> +	unsigned int idx = FUTEX_ROBUST_LIST2_NATIVE_IDX;
> +
>   #ifdef CONFIG_COMPAT
>   	if (compat)
> -		return p->futex.robust_list32;
> +		idx = FUTEX_ROBUST_LIST2_COMPAT_IDX;
>   #endif
> -	return p->futex.robust_list;
> +
> +	scoped_guard(rcu) {
> +		rl = rcu_dereference(p->futex.robust_lists);
> +		if (!rl)
> +			return NULL;
> +
> +		head = READ_ONCE(rl[idx]);
> +	}
> +
> +	return (void __user *)head;
>   }
>   
>   static void __user *futex_get_robust_list_common(int pid, bool compat)
> @@ -481,11 +498,15 @@ SYSCALL_DEFINE4(futex_requeue,
>   COMPAT_SYSCALL_DEFINE2(set_robust_list, struct robust_list_head32 __user *, head,
>   		       compat_size_t, len)
>   {
> +	uintptr_t *rl = futex_get_robust_lists();
> +
>   	if (unlikely(len != sizeof(*head)))
>   		return -EINVAL;
>   
> -	current->futex.robust_list32 = head;
> +	if (!rl)
> +		return -ENOMEM;
>   
> +	WRITE_ONCE(rl[FUTEX_ROBUST_LIST2_COMPAT_IDX], (uintptr_t)head);
>   	return 0;
>   }
>   
> 

