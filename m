Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571932;
	b=UK1Caq1uVRQFIsPb/BluJISm48T2pFmurm6POL0iz43mJwfeE8CIYGgYxBeIq3IIySSe
	 6xbomkSE6B+BiEA70o266LMpnHBAjgTQXMrbfjI9zHLmDjl5GUYRqVhIq47oVuQJMmu77
	 xpOoxps537XlEybW5m4BWloeJwM7JkonB9V8SnBg4JkjYlLeGn+iCSYjiY9HQuZ4DAjsK
	 ZxwWlCYLf/iH4Qcl85q5hFburGQRrxSWtIEvku31g08tcUsh/leIny6BAQZdqWltv4SPK
	 5dybhw4UkqunJdOkJSeUMy9cSN93d70VcDrxTsfXsWoDb4YFeuEIiX8ueowULpUa8+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fFcaW9gUqlDtu1c7VFjX6sHDhKI8J9SbqxcGFtaPsE0=;
	b=CS0C8rgy/IzsjiEzj6Oo/SBsAkEsepmR9DEhrd5FbhHpuEb94Ij1PNGEarBtfYSsoiXV
	 +PCO9vHifBP/xuywdPhyxhwrSO5KfUhGPaNRfEF27UpEGQktZFX1eZhP8TnIPViWyIqxX
	 SWjYNGCnXN5+/nI0n+0X6TL4WEVOA5+JcSILpLwLiMaWIW1ptnBzpHmoEoblD8o+z6VYH
	 xgwAAMh2C99LE/hHjueBYJgB9AA537yoBM8Kvt0dRVuTDvoLE+CwX6OpmbdmedDz6zEYH
	 AijPhZ6yZTTKuEIg9zRGNNKrsue1qzHVWYiZUZ01mdt/tI5jlhoHKtvJhxMEhcwT3EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m0eaXikS;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3827606A322
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 15:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3827606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m0eaXikS
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e47347279so1725852f8f.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 07:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796571930; x=1797176730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFcaW9gUqlDtu1c7VFjX6sHDhKI8J9SbqxcGFtaPsE0=;
        b=m0eaXikSHCniFx8c+rO0g+L7b14ik30y+3mmaZNxq2MoTOx//meeGkBZ0Qfq1+hITv
         8DmAitzDGIDSGETUQPqxzdJhtXJyD5zCmjNTc1UjIeJA9YH3WdJiHYniKGnog2DHCV7E
         dOoxP32nhO6Br1TP38GcKYo7mk0V2uvtbxHUwNlCF4qIE0LblwQwfIawh4zQ+sKfrvO/
         mcS04TpW6x+61LBiBJSvyhnHpSyF1fl8VXQf7rBnpSiiVhElZxdggK+yowhAD0ZdAZu7
         aZov1aXMvgnP++dgzcZQr/iVyWHfGnknNS+xpSb6eYm8T8L5VcxcX6UhHyyTEWssLs0r
         OYLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571930; x=1797176730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFcaW9gUqlDtu1c7VFjX6sHDhKI8J9SbqxcGFtaPsE0=;
        b=DZLkqSxHbympfBLYufca6PvZJyoN3N4Aji4UYj2vpRzavCFbr5R7pBt1nQoUYYPlmc
         Xtg+Y2p3FlGtgpIT5wUCWUGIk9o2cXhlqah7AZWfnjHxD5kQK6Dpae9IL2sFhC8PWvtS
         FGVrIGpVk+A/nKFlq2cRhlt9enSK5JfZ5hxNw5r2+DyxLXRV+tUvGiFySou4OH4HJqQC
         LSUkTJlH47f8jy15lA+sx/6XOv2j7w5sRLcRe4KyqS/wN3MvSjs3pzB0JGy1h1qvO9mv
         akjtPtfGY0S5S/wTbAZv8cXpbsqI2xFah16huO1gmVhxolbJ9BbyZps3F06VpACkVqZy
         R++Q==
X-Forwarded-Encrypted: i=1; AL+hErH4RFKfQjUj0VUwZYyRsmRvZxZSYsrZb0UxfuXkw9A7QLLeig89yRl4NbU9k+KMw/nWwYZguti6kzgbysZ3Yi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTyZzmnTlkbAJWzELN40evTHyetgmdxvP/DKUOxSzxErUjw73d
	clK9oYnhaWK2CDrrFu+LN8RwiFmTctrlXlxAF5L4PM2GWSNBgwKjLD2r
X-Gm-Gg: AZFdTZegsUIjjGazGLSavJ5aqqTvJZC5FfmM+lRkC7gO1B61YrZ1Vt53VYAAE/X8Vrh
	N7eLV2hY9e3HlSUbEv4vj+qaYNJ7khFDy2iRRscusMxYFKrBjYaZK8dZ/pTh7rwYBQd31MK9JDp
	EB/SU2K+/1JC17UukmxqGt87jreG3xUFZ3eOGC8pLCSSMyz3+V8/BkKtFZO6icaRH74/rAEyEfG
	COkkbuFqQ+BH8UozNN0YXPHCn0hOLPHBxZz+pwBemUhUJG7BOq368+lpk2amjiJeSUMuHDX6PyF
	/GyKDJK7ukUOuXLodxlE+GtDTg3kDGJRI8UI+ZX8BHRHCfmTHXd9OCmeFbQ2b2qSlJrbs03jl3f
	EO6ZFkuPmWmx5La/Pvq4168ORlEoSZokU+rG6Ja2s0vL9gXFU7/78YhBL8OUozW9lHyYNfFESpv
	XlmMcifJIXWxWIPbUxKNWTmsJgfcHhASvR4RGw5JpvlwUvBfTaTu+N9FvJJn/qERhrje3Ic19VP
	MNCSkYy3+ixbHuNGqPsOYw89ymsrqmWNr81E/VUcgSuTQNt0eOlb3QMQC3nz9cAgV+H7ZvNH6vo
	DhUWH+F7sDqHgNRV+9CQqJS333iksmMOGVKoq6yDP/0U+uTwOYJ1PuOD8YCx+NXj0MH1QbRV52A
	=
X-Received: by 2002:a05:6000:480f:b0:4b7:760c:71ac with SMTP id ffacd0b85a97d-4d1e8612016mr16380104f8f.24.1796571929896;
        Sun, 06 Dec 2026 07:45:29 -0800 (PST)
Received: from ?IPV6:2a0d:e487:419d:c934:db1f:58a0:980:8f76? ([2a0d:e487:419d:c934:db1f:58a0:980:8f76])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm18222113f8f.3.2026.12.06.07.45.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 07:45:29 -0800 (PST)
Message-ID: <e6dc72fd-4ff2-43b8-8c98-f7e1f0d411e1@gmail.com>
Date: Sun, 6 Dec 2026 16:45:27 +0100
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
Subject: Re: [libc-coord] [PATCH v9 06/14] futex: Use the multi-robust list
 infrastructure for current syscalls
To: libc-coord@lists.openwall.com, =?UTF-8?Q?Andr=C3=A9_Almeida?=
 <andrealmeid@igalia.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>,
 Davidlohr Bueso <dave@stgolabs.net>, Arnd Bergmann <arnd@arndb.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>,
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-dev@igalia.com
References: <20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com>
 <20261204-tonyk-robust_futex-v9-6-743d68d488b5@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261204-tonyk-robust_futex-v9-6-743d68d488b5@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/4/26 5:15 PM, André Almeida wrote:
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
>   include/linux/futex.h       |  4 ----
>   include/linux/futex_types.h |  4 ----
>   kernel/futex/core.c         | 58 +++++++++++++++++++++++++++++++--------------
>   kernel/futex/syscalls.c     | 24 +++++++++++++++----
>   4 files changed, 59 insertions(+), 31 deletions(-)
> 
> diff --git a/include/linux/futex.h b/include/linux/futex.h
> index 0da95f94cfe9..75a83f262d1c 100644
> --- a/include/linux/futex.h
> +++ b/include/linux/futex.h
> @@ -72,10 +72,6 @@ static inline void futex_init_task(struct task_struct *tsk)
>   	INIT_LIST_HEAD(&tsk->futex.pi_state_list);
>   	tsk->futex.state = FUTEX_STATE_OK;
>   	mutex_init(&tsk->futex.exit_mutex);
> -	tsk->futex.robust_list = NULL;
> -#ifdef CONFIG_COMPAT
> -	tsk->futex.robust_list32 = NULL;
> -#endif
>   	tsk->futex.robust_lists = NULL;
>   }
>   
> diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
> index 20123110c80d..a2b4ec0cb125 100644
> --- a/include/linux/futex_types.h
> +++ b/include/linux/futex_types.h
> @@ -21,10 +21,6 @@ struct robust_list_head;
>    * @state:		Futex handling state to handle exit races correctly
>    */
>   struct futex_sched_data {
> -	struct robust_list_head __user		*robust_list;
> -#ifdef CONFIG_COMPAT
> -	struct robust_list_head32 __user *robust_list32;
> -#endif
>   	uintptr_t				*robust_lists;
>   	struct list_head			pi_state_list;
>   	struct futex_pi_state			*pi_state_cache;
> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
> index d15906f3c80c..a0a391330408 100644
> --- a/kernel/futex/core.c
> +++ b/kernel/futex/core.c
> @@ -1223,7 +1223,8 @@ static void exit_robust_list(struct task_struct *curr,
>   
>   static bool robust_list_clear_pending(unsigned long __user *pop)
>   {
> -	struct robust_list_head __user *head = current->futex.robust_list;
> +	uintptr_t *rl = current->futex.robust_lists;
> +	unsigned int i;
>   
>   	if (!put_user(0UL, pop))
>   		return true;
> @@ -1237,8 +1238,24 @@ static bool robust_list_clear_pending(unsigned long __user *pop)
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
> +			continue;
> +
> +		head = (struct robust_list_head __user *)
> +		       (rl[i] & FUTEX_ROBUST_LIST2_ENTRY_MASK);
> +
> +		if (pop == (unsigned long __user *)&head->list_op_pending) {
> +			rl[i] = (uintptr_t) NULL;

Doesn't this (and all the other rl[i] accesses too) need 
WRITE_ONCE/READ_ONCE to not be flagged by KCSAN?

> +			break;
> +		}
> +	}
> +
>   	return false;
>   }
>   
> @@ -1342,14 +1359,31 @@ static void exit_robust_list32(struct task_struct *curr,
>   
>   static bool robust_list_clear_pending32(u32 __user *pop)
>   {
> -	struct robust_list_head32 __user *head = current->futex.robust_list32;
> +	uintptr_t *rl = current->futex.robust_lists;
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
> +			continue;
> +
> +		head = (struct robust_list_head32 __user *)
> +		       (rl[i] & FUTEX_ROBUST_LIST2_ENTRY_MASK);
> +
> +		if (pop == (unsigned __user *)&head->list_op_pending) {
> +			rl[i] = (uintptr_t) NULL;
> +			break;
> +		}
> +	}
> +
>   	return false;
>   }
>   #else
> @@ -1514,18 +1548,6 @@ static void futex_cleanup(struct task_struct *tsk)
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
> index 4a45bace75fc..8e7aec8fe03b 100644
> --- a/kernel/futex/syscalls.c
> +++ b/kernel/futex/syscalls.c
> @@ -27,21 +27,31 @@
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
> +
> +	rl[FUTEX_ROBUST_LIST2_NATIVE_IDX] = (uintptr_t)head;
>   	return 0;
>   }
>   
>   static inline void __user *futex_task_robust_list(struct task_struct *p, bool compat)
>   {
> +	uintptr_t *rl = p->futex.robust_lists;
> +
> +	if (!rl)
> +		return NULL;
> +
>   #ifdef CONFIG_COMPAT
>   	if (compat)
> -		return p->futex.robust_list32;
> +		return (void __user *)rl[FUTEX_ROBUST_LIST2_COMPAT_IDX];
>   #endif
> -	return p->futex.robust_list;
> +	return (void __user *)rl[FUTEX_ROBUST_LIST2_NATIVE_IDX];
>   }
>   
>   static void __user *futex_get_robust_list_common(int pid, bool compat)
> @@ -76,7 +86,7 @@ static void __user *futex_get_robust_list_common(int pid, bool compat)
>   	up_read(&p->signal->exec_update_lock);
>   	put_task_struct(p);
>   
> -	return head;
> +	return (void __user *)((uintptr_t) head & FUTEX_ROBUST_LIST2_ENTRY_MASK);
>   
>   err_unlock:
>   	up_read(&p->signal->exec_update_lock);
> @@ -481,11 +491,15 @@ SYSCALL_DEFINE4(futex_requeue,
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
> +	rl[FUTEX_ROBUST_LIST2_COMPAT_IDX] = (uintptr_t)head | FUTEX_ROBUST_LIST2_ENTRY_32BIT;
>   	return 0;
>   }
>   
> 

