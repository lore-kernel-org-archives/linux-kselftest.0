Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376454;
	b=piTt9hsqYorEB3kjESWyuoJozg+ibQtENhPleV6+9W2YD2+tBX//I0yvbX3Jb0J5pa03
	 R3mm8kjP4A1CMIneAOjrkOqnXGGFwNVm/2X6v+0H0zPPPqYiF+vA+5kAC7Fdtd1D9YCxp
	 iemXEMe0/wyf16JKNZ53JLbc1vR/IarQdyZ0wqL/2j1KSXAt6OcNK8zc+6Hx5JH0YtR/b
	 jghrSrj4DRjEmaVbYDbae19bYQs7qyxIAZW4CkhTQ+LEFSm0FXd54pM78vf98oDRbvRAF
	 CXxr5ZN80McBKkBT6SEZlQykUJdU1OhxMXc0azCei7vxqyUm9Xv/l7RLJeQwXODS0Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nFYny9MRAH4HfiQD/WROS52UMf1V1cL3FqVrykx/F+0=;
	b=tv0ED/BpAyZadVIuLzJYtDxrsj7vAXC6mt0RcGJTlt/MrPdLhgITLBpuoqDBxS+qep2V
	 8VT71Z1BLPPzkRICA7M8tbpcfk4E3Rwbqr5mBEoyFa+awW6AwoQ9WHjmE8rKDRea55sWZ
	 V1dkYcHBZyqw72iBnbpwHLIcWEq5ztc4pch950QSnT0RyovxbNA00r1QxZI+rHfbVxdQW
	 76zZzxr/p8qgvgl+aKizD2SPHfOAULFDRH/IG6HB8hWQ8eMhHJ4xiTQU0xAZ6I8U/Bx2z
	 vhUBK+eHiwqUAcEnK6bGTC/q2WgKYosu1Tk3RXQli8lwp5JZCNGj0zOFIRJ4ewvpZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTCsWhZQ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EBE606A32F
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 09:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8EBE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTCsWhZQ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1239655f8f.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 01:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376452; x=1796981252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFYny9MRAH4HfiQD/WROS52UMf1V1cL3FqVrykx/F+0=;
        b=HTCsWhZQpGKxjjJz5PqgIYow0GZW5S81UVmyZyxK0L/7RgRjBncn/zUvih4VrFFTY2
         uqEE5tpNexYCkdueSIa8W2DiFNBh7R00R03WLgRG2EUehBYoRhbjbIs/rrePYUQe/xBQ
         8kEfJ6/WEmuVzAcWbKKzDpTw7Gi2L0BaVoMmaWQBFqvhQ0t0IDB5Lo3wi8QXVnwr5fb4
         qRytWNtyAoYpOW7bD+VLfZTk26yyjHhQZyMoFdMuX86kxj2b63XIukEv5u+W8hsPzPmf
         Oq5eO87sf5jp3qQQpKgyB1mpslqQHsZApZ3gHcaA3UIsUCqcCiGxqXhYwT0CPlVPoFKL
         FpCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376452; x=1796981252;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFYny9MRAH4HfiQD/WROS52UMf1V1cL3FqVrykx/F+0=;
        b=RrwJzKWAUZ3KTtevHCuRC49ksmFi+GGggE96EUepJqpFHqoug6VFc8lzB3MggRrxnz
         aONdiiCKB/WF7BLU8/DogLnYay6l9HNkitYyl0fqA8Yc/DV7gI9y+20GULf+t64m5A4n
         9PcDZ5LSWMhAURa0NormagruLAziif4ZqS7il4W99EyZoeeuhSuv5dpk1FCtq4GsMSx9
         KJHDRUR5+LNKiyhlU+e/j1reVh1eEQCJcjl+BcLNNDpv/Lkr+ntz4Zf25yFBS5F5ckvM
         DAsCv6nwp5Ak6XzE9Q7O5HrfqegRrv+Ijlld+mZfMv1q8YI9qBgrQPVkH6FAtpv33TWc
         9hrg==
X-Forwarded-Encrypted: i=1; AL+hErESFxw0Q4HE3x9oFXQIK/U9KpfwblnxRmQZsYX2D6D0dMIz2ylWZqMYlVVXZKUV04XSk90nTKaUEY7+/n5T/Jc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9+kjz0eBE4LVsfp9pPzgtae2U2sv0FOsX/Sa7JKrfhvrwrz4P
	npv9v8sH51F0D1FqcR72QKICCHQPjnU6QX/4nLJsx3M2rZFbI5WctpZr
X-Gm-Gg: AZFdTZfRcdPyUnsXIUqIzuto5H+Z35dCrrtW5kTYEdcwPJG6UnLmGgxPNhjJxsm7nTE
	Vc1LtqKSWoR8Q7ZcGRRvwozHK+r38VDcdnhhVuiKj02jtfKeir16lBjDszrDr+3yMJkwQTG87t2
	eky0GQiNTg6hzEZAd9NKb8jIEoQYxV7ezgPkPSBy+o54rqg9mbkfum57HJ4y7eMQ2cxyuGpWvel
	YkM/sdPHquAtn992xGicueEnu+PFTiRR32XDe+io5YTzulrlL6gSuxNlP85dV77jbwL1wv2jggh
	kmvepuRdJSfcC3akGtmGC+xgkAvAx3B8ZbIw+gsoB5ns7mp9VmBCXhIvj6LQ3eJFg9QcV4jaeOB
	XgBJXr7ymYpXyKIPHUpwSLT7eI0fHsir1QeZxY0O6xSoLgYWESt4VibkUSCIGEH2zRbbcNgjHNu
	X3KATUbiAP0a49ZJzXPunnq7DWwEg1IUnmav70zrHRa72lcADCUsFOgDWr34wipMd3Mcos24yzp
	rZyLBK5/gLsNECathx4VxuN6dPbYj8t24cErWykilc6D1ZJqzb9qCZaGHI4Bvu5Szv5MNQ1QHRy
	6sD53kCjoN0p22Lz2uHx4a2miwndtD0QyOp3nAiI3gH1XijyeCKPTvCbrDIlHkOTRCZqdcbMOCs
	TBw==
X-Received: by 2002:a5d:6602:0:b0:4a9:9a59:c7a6 with SMTP id ffacd0b85a97d-4d1eac5a93emr2374062f8f.16.1796376452106;
        Fri, 04 Dec 2026 01:27:32 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm4197164f8f.15.2026.12.04.01.27.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:27:31 -0800 (PST)
Message-ID: <e9d8b6fa-0940-4abf-b81d-b649dfa65706@gmail.com>
Date: Fri, 4 Dec 2026 10:27:30 +0100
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
Subject: Re: [PATCH v2 1/4] userfaultfd: write-lock the VMA before clearing
 its uffd state
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-1-308ce557a7b6@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-1-308ce557a7b6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 6:15 PM, Mike Rapoport (Microsoft) wrote:
> UFFDIO_COPY and other uffd operations run under the per-VMA lock. They
> check that the VMA is registered with a userfaultfd, but not that it is
> registered with the userfaultfd that issued the operation.
> 
> When a userfaultfd is closed, userfaultfd_release_all() clears the uffd
> state of its VMAs without write-locking them. Another userfaultfd of the
> same mm can then install a write-protected PTE in a part of the VMA that
> userfaultfd_clear_ptes() has already walked. The PTE keeps its uffd bit
> after the VMA is unregistered, and a later write fault makes it writable
> with the uffd bit still set.
> 
>   close(uffd1)                        UFFDIO_COPY(uffd2, MODE_WP)
> 
>   userfaultfd_release_all()
>     mmap_write_lock()
>     userfaultfd_clear_vma()
>       userfaultfd_clear_ptes()
>         change_protection()
>           // walks past addr
>                                       lock_vma_under_rcu()
>                                       validate_dst_vma()
>                                       // installs PTE with the uffd bit
>                                       // at addr
>                                       vma_end_read()
>       userfaultfd_reset_ctx()
>         vma_start_write()
>     mmap_write_unlock()
> 
>   write fault at addr
>     do_wp_page()
>       // the PTE becomes writable with the uffd bit set
> 
> UFFDIO_UNREGISTER is not affected since
> commit 35f7ecd55ce7 ("mm/userfaultfd: write-lock the VMA before waking
> waiters when unregistering").
> 
> Write-lock the VMA in userfaultfd_clear_ptes() before walking it.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-5cddfd13-146a-47fc-97f8-feca4b2339b4
> Fixes: c88033efe9a3 ("mm/userfaultfd: reset ptes when close() for wr-protected ones")
> Reviewed-by: Suren Baghdasaryan <surenb@google.com>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
