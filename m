Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107948;
	b=NQxu3ghy4nOMXor0Uy7WKXabAOzIBbPePlEkOLCBquVZ2Q1dFjIaOdzjV02rRL117kBD
	 2Irk9PLdQVWrJoQFNNDugzvdSE4O9bI69rBzcerLIy18W1Lc9J3FQg0LWkC7FrGrqQsPC
	 Y4p5Yk8Ss5O5i9GH1786bR8ZOoQrwxcEn0Le12kDuiXcYqH9nYcbow4luVX2O4Xqfs5w2
	 Sh2+x41rFpHa6O93uumc1pzAz7+R7BU6sUwkKIbfQF8DuT1HMkmK4O3prhTUy4V9HCQnO
	 BOiwHjHn92YfTCjo4LTwWvr0jqa5dkM8GJj0MGSGh9zqdPp+WqLfEtbevkwvxCa3JPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rQhHprD3BDs/8VNTlybbyQTGxQoz3MJEMFHw32Bd6GU=;
	b=V3/9D50SGHwumYtmZCK0fA1+t1BcZcnDK9F2g+uhGkxCtG8aS6t0HWwFDYTy+Yl0E2Y7
	 TLF8tQckHhZXqvnh9rZNbWe3uMiyI36diYbeHm1tprC4j3gbFiww4D1pTwJpVG65e1+5B
	 5rB3iVjVL0Jf8NRMSYu+voC6OX4y9kYqJfPtzFvj3eFWgT6iyqEp79gzPHE2o8W+O+YwF
	 OVODNjso1/oVatVNi+D9jNUQvveURI52ZjJ0b7ihv/+oACkj6uKU7CYCl1NEDbliVYYUe
	 PIVKURER4+voVjBKbe5iYYa6C0HL85YXsPpnUxU4DT/CK68f+OQDheYNIAxjJMHHvag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCppa3Rf;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5374C606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 20:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5374C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCppa3Rf
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1291581f8f.0
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 12:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797107947; x=1797712747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rQhHprD3BDs/8VNTlybbyQTGxQoz3MJEMFHw32Bd6GU=;
        b=vCppa3Rfsi1XZn5vH/SRCG0Dkd1GQ9NnReUbbWH0eQfyQHYrIyrbHK8v6eEM/Q0a7k
         VUx/9+ZGIhvKo+VBlh/jo41aKTy+gkmMCWammp7b495e8qR4afaOh9uLCVlldZa8mo8e
         6SoLmQY0ORsZRDUKMgqr4DY+2MZTgb1fckRRQHNCSCbf5MdzeERPGR63FKMxryghQhO4
         5MRwdpZGRIeJEZMPTC+w1LZnvRkNCE5A+PQ0Ng0Uzmy+S1YBWUX9Jqr3MJGDTdV0O8Wj
         GBpDSo+oHUbm/wjBLFHxH7jnmgWTvwaxNDQnvWL18HGvZ3FmYBdnvj0eed/oWicKxG5q
         brzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797107947; x=1797712747;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQhHprD3BDs/8VNTlybbyQTGxQoz3MJEMFHw32Bd6GU=;
        b=PgORFxz5Z40WrTgtVAqHMCmTVBcW98Uyg8EUZaL9UbUgrq3czHDSr/ionJ5sEBjiPv
         xvQPFaHoCkn2XsXu2/+8/tB3i4G02RrvAnsQEQjcAewPcrVwoWHoqohUnMxrxDyVVp+1
         9QVqdeYPZtcaKSSuh63QEj77jqKTtGPqIpV/z4e7ANfnhC99FCFa8Moie20qIwl6Ore9
         6ItH4bf44xVcnLB9TKXJ8UbLsXfTMV9zmDMoK42DhGPuYrlkWpVlu9483L5Bhf1QWsqv
         vugpTppHmcR6/NKMJX12Dnu1sBmu0vwhlSZUZ4F7eozHv7OH9yZNhkC/0dJM359AZjQ0
         B7PQ==
X-Forwarded-Encrypted: i=1; AL+hErEqwXrqgnlFK/Y9MPczYfWLymkECWHXTDj4FdNo7fXp0EjVncqK2emfcbsXjPN2zk77EbHKG5O0q8RdsbFVCS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uECZ0fgRlejvvS89QWnlQAC5ohCU9oPmq51HJquXcYNEr83zgnb
	BWNTQLMs5f9DDTnzKYmmKKy7jOwK01YoOt+FYaKex0i6zKSBsDUNng1M
X-Gm-Gg: AZFdTZdIn89jn8dT7JzIGv5lwbwWnc64DwkhVfvCleww20FwLtPjXEeycWh9tvbo9GY
	J70i4r3Diktxarvyhs743sy+p030EWa4Zzb/5DGg5WmoPwt3TJZtH81a9I+hkBPze5IHA0+SB5N
	xLv/SHi0yJ5i2+lJMp4nc0rr5b2FnfDCZpl733OMjW+dbcvGHG2ogryty0PkUCdTMpsta5iOrN0
	vV4dFHWvZShT/9YzD08c1kvjybzPiCSD+jVFzgRVozjd6dqAEdcn3cM5l5qyTaISKylqS8eaIuZ
	9hGKFf4eUWnec4DObG9Jl1Qyhfh7O8NLZQEqsW+Ni1hSyXjhCvI/9BMuvwk5jW9rBzXrUFTi6EL
	ZU+MY7wyrLajMzxSAg6t3sVTu/406i1hbv4G5rTqGB2RKZCU3vvfyUz6r/rsJTy5xlNT7vJ1t6A
	9FiZ2TmBV+6klGuUwDu6VkATVK47If/SsucEUF+riMQ0RlzV0+gywShvEWd7T0LLKR5LX0nF+5Y
	SEQLwlU9sFCWFIsMyijXLvlJoTerBNg+zGLmEIYMPLVd4RAGqHqI7kfGwBwAUdXFBTZ7bWXw7S/
	dYGqgIOXwWANeRGK6NZsn8PSdEqYx5DUwNWcRUZZDp9LgFGaGjvDM9OmfLE5J5kg6udozdUiHjO
	HBfw=
X-Received: by 2002:a05:6000:2c05:b0:4bf:2f54:9818 with SMTP id ffacd0b85a97d-4e558613f58mr3002703f8f.34.1797107946696;
        Sat, 12 Dec 2026 12:39:06 -0800 (PST)
Received: from ?IPV6:2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f? ([2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61b8ca232sm496762f8f.27.2026.12.12.12.39.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:39:06 -0800 (PST)
Message-ID: <34b69462-9c71-4c7b-96c6-e975b2faa2ae@gmail.com>
Date: Sat, 12 Dec 2026 21:39:01 +0100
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
Subject: Re: [PATCH v10 02/14] futex: Make exit_robust_list32()
 unconditionally available for 64-bit kernels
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
 <20261211-tonyk-robust_futex-v10-2-b67ace9ff926@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261211-tonyk-robust_futex-v10-2-b67ace9ff926@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 1:27 PM, André Almeida wrote:
> The new syscall set_robust_list2() needs to handle both 64-bit and
> 32-bit robust lists, but not every 64-bit platform have compat entry
> points. Make exit_robust_list32() unconditionally available for 64-bit
> kernels regardless of having a compat configuration.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   include/linux/futex_types.h | 2 +-
>   kernel/futex/core.c         | 6 ++++--
>   2 files changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
> index f58616d7e20b..c2fff39d4072 100644
> --- a/include/linux/futex_types.h
> +++ b/include/linux/futex_types.h
> @@ -21,7 +21,7 @@ struct robust_list_head;
>    */
>   struct futex_sched_data {
>   	struct robust_list_head __user		*robust_list;
> -#ifdef CONFIG_COMPAT
> +#ifdef CONFIG_64BIT
>   	struct robust_list_head32 __user *robust_list32;
>   #endif
>   	struct list_head			pi_state_list;
> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
> index 05eb4155ca18..077c9d302e7b 100644
> --- a/kernel/futex/core.c
> +++ b/kernel/futex/core.c
> @@ -1230,7 +1230,7 @@ static bool robust_list_clear_pending(unsigned long __user *pop)
>   	return false;
>   }
>   
> -#ifdef CONFIG_COMPAT
> +#ifdef CONFIG_64BIT
>   static void __user *futex_uaddr(struct robust_list __user *entry,
>   				s32 futex_offset)
>   {
> @@ -1341,6 +1341,8 @@ static bool robust_list_clear_pending32(u32 __user *pop)
>   	return false;
>   }
>   #else
> +static void exit_robust_list32(struct task_struct *curr,
> +			       struct robust_list_head32 __user *head) {}

Breaks i386 CONFIG_WERROR=y build because the function is not used 
(patch 2, 3 and 4 fail, 5 and onwards succeeds).

>   static bool robust_list_clear_pending32(u32 __user *pop_addr) { return false; }
>   #endif
>   
> @@ -1472,7 +1474,7 @@ static void futex_cleanup(struct task_struct *tsk)
>   		tsk->futex.robust_list = NULL;
>   	}
>   
> -#ifdef CONFIG_COMPAT
> +#ifdef CONFIG_64BIT
>   	if (unlikely(tsk->futex.robust_list32)) {
>   		exit_robust_list32(tsk);
>   		tsk->futex.robust_list32 = NULL;
> 

