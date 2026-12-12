Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053264;
	b=bI34ARm/vbIcsUh0BCs5MV6oLwTnxV2YL5qEV5G28cBFnuOqKROJNbAYNeGaksBKw4RO
	 p+dcluH6RmVL0Uiv7wCDU5I1Yo+YW5Z3ToV3b9KTyNqXbRRn6MEO4c4a0qVSr1cUdvrPS
	 TsbB9+gBSNVMPfbajMwFfpN52WVhhy/B5ACR0u2/mAs+eO/BnZYQs4smuwfObBvtbKAq4
	 A+IwoQ3YoiV5KBAuI7S8yO9Q2Hf0IrvgypRu6ZazdRzdSg9XVEbZq/IqGUNwdCFYxLzUQ
	 w5VdGpq0mtXYxgVvFNHyTtEt8Y5D+8RXdKMe0gpZGftt57mOECi0emy7/BlAN6urZ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
	b=e8hAnufMgVHF5yZZA5idkt7WZ0x3ynKZeqH1xl6u46A+zbuQsz2QRqkBO4BPbbxuuYOU
	 Q+K4fIsd+gpRLPKCyBA+n8eymdy3PenzzuBa+tSxt5WTxHsT1bDJmjy41faw9J6QKXXpd
	 0KbXitZ2BUxSPTQ4iO/zBOW/rheGNXrZSfS0cP8c6lgFIKT9dd029vdU6Hks2UrcdPekg
	 VSy3qnX2OF0KxHsBvofqXMDmd+SZqISHjWcceja9IZnypCFDttsgusrc+vzE8hpdKS0F/
	 oO+h50EE3wdNh9YEblBZtZdvKR4QcLswMpolyYTrcyQ5x5t7bwf8cfoyNJflsBYVzNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A05606A32D
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 05:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A05606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso979295137.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 21:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053263; x=1797658063; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=Bb9oEZCzCeeGW4clIevc/mUBb+0HgnQDzj9t3EwtLqM73vpohP2LJcetCp91n+1BXi
         7hMhXzCy4TKmhW38YzIHGUMmfXRO70HBbe/clHA8Dt7bKD3upay9oNO9NVvJbA2ikwX6
         OLv1N3inJS8bE02c1GUihBfJhjnEuaNuJXR8nrZ2KPzRIbK/kUuEhpqxA+mOZNZrTYpJ
         Kei2V0hGq5rujpsdSZOj82JrpBtOAfofy5zmFXLoVPTEpykDGCxUKjc1xmyBB8mmuPX/
         UcfhG2mZZQcssiKCg0pW1foV9RkKxCsuhMcw0XoeFfLiMze1javIsl0pXI4ThLUlEnIc
         w1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053263; x=1797658063;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=JmudHQjj4Vj5FiswaEIvixi3S38imX4yCKad15jSVDCTMXcctqfPpidcsWf591mXV1
         MsYsohUCqVIZdDRm+FRna1IiOVkwoA+hKJhc22e8u0HjdD9ykHBET8EouWG2vI4IgdfZ
         dQnSo/UvHHIZ5q+oe4SldcbAIn+0DdwHXGQXMBDFs4B6Flcr70pRZBXMAgCNcvfbaK6K
         I/7HArZfaNlfCK+7P7ZS91L0/4ybEG+RArzvoJpKi4Q7JJvObE1G5F7Yi+63dC4L8f6s
         p3Uiw4TFlD16/aPqaab1ze455LGWJei8aZDg5U1eO01QjZrFodYr1F02enU2SboqDYZd
         R+TA==
X-Forwarded-Encrypted: i=1; AL+hErFf/LKnPHoO7h7CrCVre0PrNohocAX8UiYwNjYtpD8A3x+YPcSO3LqXweDbu3YGMSRytn+nkcx5J/QUhEEApKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb+cG57LtndrDUYdG7Sg1vRH8q3S38p6L/KKrjFNguBRW+6Mgr
	fppaDNDWilvXXNpD7zesk0bSobEy1jQYJeOINgexuQoaUb8Sob9Gt++X
X-Gm-Gg: AZFdTZecrxQDra77L5CPVrKa3r/oWRGBZZhDOpyAbUdZhkpmZTOReztz7x6z8nFTqKx
	krV4wQ75krkdi3tts+inOP4YAb5iJpd9EdHWGu/PSdsQ0U9zIGOtGLoUV17cXxfDeX5ve35bRS3
	zBfXArgtY3RTmELC229u6iqs0p1Q3FZq/avz4HYUl6wui6t7vhgEkcLBOiO3koHSb5YcU3bBLM5
	Ixjuh2EydvmpQP27voeSVbzPgwzT0jqql++34E9l+Jn6WO6X7rHMFW8+OEN655vGG6pllGmwhpf
	aP/Jtz8x31JLrpetrtlo682zTX1/oGm/k7Nhft84ltnC8CvKAOofp0cqjAVB3wEH4/T7qW/jnRt
	vDcRKRrv2XReEepNBEq5sIMapo4tJmi4nTnbT9idgr3APbIe5OEheMhpPmknaFO2fhJsn/EISsh
	Bs+cFSfJhTk2knbswcKV4CL+mAB7Zrwg2SkcHW0vMkE0DxSXYbOeWogvshkWCWpZyE3hW5979gl
	kyaAXXDPlcHfeDMJo2QdqsUtK/EBZcMgGLzZH415k2ChSFa0GPaZjDDIdxBVG5ZQAt+KFES9w3j
	J84g6WdeBVGHR/l5k8lz5oTpuawuO7svG0+BfRVucUgNRUw7PF7qUxdP0NPaqZMCF1p+MIUUQZq
	CQ1ydDOyPpr2uYW5WArkPtWOh/Mk47Albew==
X-Received: by 2002:a05:6102:c13:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db8e17bc10mr88975137.23.1797053262967;
        Fri, 11 Dec 2026 21:27:42 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b1adsm1837449137.4.2026.12.11.21.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:27:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 21:27:39 -0800
Message-Id: <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Tony Ambardar" <tony.ambardar@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
In-Reply-To: <875wwz4oxu.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 11:06 AM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> This was my approach last year. At the time, the concensus[1]
> seemed to be that adding global variables to the core BTF would
> be too large for some consumers, and the extra ".ko" approach was
> brought up to solve that.

> If the concensus has shifted, and we think it belongs in core (with the
> option for embedded use cases, e.g. Openwrt, to disable), then I'm even
> happier with that. (Ccing Tony from that discussion since he had chimed
> in regarding Openwrt).

I'd go with base btf.
keep the kconfig default n. Then nothing changes for Openwrt.
