Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108089;
	b=vvB3NvRQrsW7/t8V8K0kF0FLtrj7Bv2cnkqfTKF9/q00Ws2sczJrBu0U0NKF0WbZ1ewd
	 hn722JHSiEkwJ522fQsBVf2lB0hNXWdu0+kufdIF4dSde95A7LJwwmPbBTEIoGXMphDb5
	 YYGlK/kKKEnwK2KppJXRqpLx0W7go0RStLDEv5fU1cBA6dPh0Vlf2PSwFqoc4PzzScvZd
	 3fN6veXPkcG0YWTWSdiuHXd4C4YtQJYKh3TCLocb8ItkO8OYja9GEq0D9Znw+XG626KT9
	 8KVV+4EiZvKTYA7RJED01fgnZEU9gks0F9Fm06X/KbXn9KyL5rml5ja5b2Ht2PwuWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6OV8KKEJXAUskN4J8gSBtoZyOatBRaIdNNIZOV8Kdv8=;
	b=1OLZwM6vogsBARO11OAVA8lWSYgAV5VylN6YzPMnIydfOsr8d2yaAnDn0JGfNGWXyQGv
	 1PGcDsSFAT9HNKft3WgVZBqmsZokqcp5h/DCVh9lp2TGHwag+5+wNBtMxc1l6mo4ZBogU
	 RM6LlTM6t1nPTZ7YkWzevqnHmxRUq27C/zLitBAum79nUklNNbty/g1+W94/AdHQKwWrO
	 0kQaao+ojQjMpVcbd9uas3UI+F8ZlzoA36mzQTNu5F+QG6LhR88SlAbYebcYR81PovUs7
	 Sb5d53GUY+/Q2YpwH46eXBxBZ/B+qy6xIHyUJMoxcooF9W2kBHZHjMxV/IAefoAWQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POVclECD;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8214606A31D
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 20:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8214606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POVclECD
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1292502f8f.0
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 12:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797108087; x=1797712887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6OV8KKEJXAUskN4J8gSBtoZyOatBRaIdNNIZOV8Kdv8=;
        b=POVclECDu2E1frhVwNwnipNlle5McY5YiK8xq7brXfLXXkQvTQNwi4+eEtjH8BPR0C
         8b/+Neyv3pF3c7ZZAFd1nLY/UDbv7gWNErnJapa04SmofxSfIs/odW4aLSIrQKK2/JF5
         WuDLfjBSk4Q0z5EKFcYmcyvS+v9buiu8vOaqVlJG7M4fG0OOYhTY5j5iYv83leoMTynG
         NJQlZthUkUIyRi60wMFV3G9oQTSmmo44KXsWWGDZrXXjU/q5nNpR4QinHwN865LWqFzA
         f6dzXOjeTNAGLqbsi0eNZRojpILPZIgmBwdCZX/2vrSiBn6pkw8w+Y5ZKCuJf9ZW0OJv
         oUyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108087; x=1797712887;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OV8KKEJXAUskN4J8gSBtoZyOatBRaIdNNIZOV8Kdv8=;
        b=i20ACBZRz16lNd1kvokjeiksNwoPTI8Bt943zhVPKuvWTE+1RzhxTd4rmm0NJcLrE0
         Ttg4XFs5jD2DdWC8QoH67888FvJvXdieHo2sKiAXM4MFPRw6ISezb4S7C0VxaUMB4SAa
         WbTFoK1q6ZzGrucSrzKP91LpEwxDCfnF/DrfE+Wu3jM8LxAGPlB1JNDwguAaMWZK46lT
         Qbf0xy1Wtkbh1XgU4ExO/G67jqyIXdjoBtFSCt5etegp5G5ScI4pOTWnNylfaJZo9Fp/
         vrpotDFWkQvh6bj214AYbbXSyXzPRFaDWZ9RsqDrAxnrSafKDB1uM2radkabIkvFQusK
         LpMQ==
X-Forwarded-Encrypted: i=1; AL+hErF9ty/DEeHrF8QWeuwMWDTgcdxUnTkpy3OX+Im/167A0kPGkjmoxYKzsrsQa37vSbt6SNRH4J39E4X/hg4GOoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWXSiKxPZVeWQz/kawDLfSrkixpiR4EI8S/vXrSfm8gNthLtas
	M0Ig+spkP1fHJMlSlhi0wy5whODnluNSd2tkmFWxCozBXfptrxdprzTT
X-Gm-Gg: AZFdTZc8wbxWOJrtIB5MF5s4O5HiF3BdZaQ9FVKDHS9uY+VMiC3rv4i0cJq1mX0M1lR
	I9KOzJnF5P0dIDlPTdxqRvTu7/ck2KhMRVsXvlZPF+GhVFohmKv/eCSELZFQ4DBxGUbxMP31PrL
	8U+WHKvp3ndBNHLUkZmmP/MISNRQFOWkVZObx9eRrUugBAIEpx3UrYRwhh45FqYeW2jzCtTgcoK
	IjI7HfAa57Tbhjk+pbPpVdMX9VBtbRa1ieCNBZLJ1Il686hbcI0bXh8GH0QnNWkCUz0lp/jEkD+
	k/ofaDzuhF5nZbnIrIaVrUr7aQ8JkcZ+WDR9c29TNwmSkmLwfpaJmrlM4/uda3qtmWqD1iGk7iu
	5SCRjwQKiWoCDaCB61CYlafKZru/eW5NTSgeCfzyOOMZFerzx3LXSq4l9LAwjkypEbc5Aq6EoK+
	sSwFLAt6cYr9Ti+iBXRv1drTaJir2j6Q6DzZ+vnmLHkl9p+S3GxULybaRaQ1lvY5afd3eLiEWRf
	3fMOxG3hhuIYm/ch5W1gN6E88t6FOOgyA5pQ5GaRi2TyKy40AQpLpZzv3SWGB8YPn5hEoTBMeho
	y9x91XIPNhXo0JXwca4IT0SHzFOOluOk8r01W3Tkw1UyCbyqYKZG6M4e1FslAqDS9N/NQhsEqS1
	emZ0=
X-Received: by 2002:a05:6000:2489:b0:4a5:a777:b5df with SMTP id ffacd0b85a97d-4e5525d0677mr2929720f8f.0.1797108087159;
        Sat, 12 Dec 2026 12:41:27 -0800 (PST)
Received: from ?IPV6:2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f? ([2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61b8ca2a4sm520114f8f.25.2026.12.12.12.41.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:41:26 -0800 (PST)
Message-ID: <ee08837a-a1dd-444e-99a2-2766faea7b15@gmail.com>
Date: Sat, 12 Dec 2026 21:41:24 +0100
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
Subject: Re: [PATCH v10 11/14] futex: Wire up set_robust_list2 syscall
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
 <20261211-tonyk-robust_futex-v10-11-b67ace9ff926@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261211-tonyk-robust_futex-v10-11-b67ace9ff926@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 1:28 PM, André Almeida wrote:
> Wire up the new set_robust_list2 syscall in all available architectures.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   arch/alpha/kernel/syscalls/syscall.tbl      | 1 +
>   arch/arm/tools/syscall.tbl                  | 1 +
>   arch/m68k/kernel/syscalls/syscall.tbl       | 1 +
>   arch/microblaze/kernel/syscalls/syscall.tbl | 1 +
>   arch/mips/kernel/syscalls/syscall_n32.tbl   | 1 +
>   arch/mips/kernel/syscalls/syscall_n64.tbl   | 1 +
>   arch/mips/kernel/syscalls/syscall_o32.tbl   | 1 +
>   arch/parisc/kernel/syscalls/syscall.tbl     | 1 +
>   arch/powerpc/kernel/syscalls/syscall.tbl    | 1 +
>   arch/s390/kernel/syscalls/syscall.tbl       | 1 +
>   arch/sh/kernel/syscalls/syscall.tbl         | 1 +
>   arch/sparc/kernel/syscalls/syscall.tbl      | 1 +
>   arch/x86/entry/syscalls/syscall_32.tbl      | 1 +
>   arch/x86/entry/syscalls/syscall_64.tbl      | 1 +
>   arch/xtensa/kernel/syscalls/syscall.tbl     | 1 +
>   include/uapi/asm-generic/unistd.h           | 5 ++++-
>   scripts/syscall.tbl                         | 1 +
>   17 files changed, 20 insertions(+), 1 deletion(-)

Shouldn't arch/arm64/tools/syscall_32.tbl get an entry too?

> 
> [...]

