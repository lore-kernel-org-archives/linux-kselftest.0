Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930462;
	b=5r7pAAOhsPTICuf/S3ytTnQV4rNU7YKbubwaTSZEZ6s6jvlMTKUPrv4HqfSlLlpzsg/Y
	 z+yFfW7QlOm/ybkUyYrkpa1TBZc6O16BgvuXOmk+Zpgmm4i6zETDQog2IBNtDIPa6qnIW
	 ZJHKNc6nt5G6a2HQT9ywvHKY1G/ncB4qMk2pwt3SRPMyNrWY4zod4anIlYsR3CUwp9K1z
	 SMQVBCOm4LKSgMJwegQOvBAa32PaWAIa1XFXUrZnaNeEht7fS2z6cOJPlIRYnzqwIq7YC
	 CQYPZUsFm4r/YZHRG7IjnmCqNdhpt7qIYsLNfH74zXS+S+90U3+B72/haqdZYlkbVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
	b=BMI/h4nMwWgSm641wGI5u06O8fs64ryiAAvYw+MiiDSihRjAk41fraONhc0Bh+kmCP+e
	 WfDbFNgrDvGZKZZUUbfs5SarsH28X70ImMXOR1AB3x7XUAZyqxXB4kltgkZpL7ayEb232
	 CIIh3Z3BkOfqX2o7Ix0lHtmwG3QVdOYyJUzUfhevAvx/ZAFr0N5+rERg++5ZZ588X52gw
	 i/jko2YuHuURljyRcYFErSINunFaM2F/xifEBlYBnbRja6+bLYn4K2+4rUaNLVHTgZg9L
	 F4Ab3egk1EYefqrOQFni5f5+iSAmIwMWNfPuJ8dhqgvS8J5h0tcORY+Kgl15C5nPicA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JQkrA3Ep;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4075606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 19:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4075606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JQkrA3Ep
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f146d5607aso7905ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 11:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796930461; x=1797535261; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
        b=JQkrA3Ep/bctCzeL+o7HxCOF41UMKRqmNym2gc3d0s4o2ZuTFIKVBRNq2JenN07+Qm
         IZieYY+9zICkN6bQNGaG1zm+IgV+mx1P765ZE1QWNpMhC/S3A6BVm3Oop4PvxK3T2l6L
         DF73x0EZuXMXgyu+mUYGF9BXu2DEvTJke96lbTXv+jzN7JL+W00BevwfhBlf6VUHh/zj
         Zn+MdUsMg2DySd9rT0jedVCIbo00awTPgR2Tpef3NivFdoihqUhZUwFl+D81NbIb8ikE
         oMwXw/Y8Wupf8vHIlymAfP3ehY5RM6srNGuR2e+3Te2ZCY8EonFhHD8rMyofXleRFiU5
         7RJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930461; x=1797535261;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
        b=hw0Au4puKu9hWpfsguZI7WvYqtE4U8nxMuIC/8AIWYtUV2Yuo45ARBSfd06INw5W1J
         y4i0osRMXvrnQOd3aaa49iSYoNyUyWoKm9huCcpc4HU2DSI587V8Fx0ToPXH9mTihgvS
         V6a61XOmRez7xkhcKNSC8YJJHx2bSWvkt5LphOVyLpaYHgTrVTt022h+LMXNossgJBns
         w5IUvV/UHGSwuBx8h7AvaHmeQwZ4dUdzQrr13vTPoJ7Rn7JM0uLQP6k7MSC1mvJkU5KB
         YK04VAYj+Aq2rDEj6DIeCFg/ZGETzRCqps9s6DhB2H2oWrxAvY7w3uCJNXLxWbEneKvE
         jwdQ==
X-Forwarded-Encrypted: i=1; AL+hErGUgoAyA5uDLiqMEQSeUgWIPbvR9jJOp1mzFF/AzfSpZixwehAVTdzwMpZaa2QAHM7YGypk3iGvNYt77yVj6L8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVH45ALDSCukn54VWFJ8fCbj2ZHkN2AjlrHzOfKH2+C8M/F4aN
	v2l24onebVG34hHdq8q2dWnhkPdFRl+3NE0+BaF3z6flM38iJMMzTdDo6cfwuz3DG/7DWCPHaAO
	2zMZLeI9z
X-Gm-Gg: AZFdTZdpzSJ0V0Is5RJoYIJHq36V9Sp4IahlGOBHiN1zG9C3m2Hu2A0cNyvwK+lOWCv
	mYGfATXDQBxvdOeYDsCKXK1GoCFh5MeLOFoHiCBzg7RszgLWpiZ340cfOcEQfik1xFrCumFMmYL
	gsg4PLHJCNvkT3c9eFl1mxrZkee7hD1Z/sUixqzI42iWhjZmpgMQj7k8htLwScCSJl531C/gE2E
	LBNJ4HyRVLJpqnPKiPiJoInuDEAExpW9iZ9ouJGKNGDKnB5B8rRxAPAZda4OST2DGCAbxgEQO63
	snw54mHbVqQh5InZo4qqTjjyNSVEUAGpeHFZ1kdVIcmaAAUz911VZgWuiBnigJCvuum+71mn2B9
	2RR9YIdy0RheRlTOr4VIhhrqjvBoF1kA2GlzSPMX74Y/mH33yN1G8O5DqJUrOID/y/Ju3sxpM+i
	Y3kpm4WtFkVeDy9LqnQRJFrsILOMm6QfgJ5zGDrewvUMPpHEw88S/uIxgjRe7qdU/+mL6Kv9+GQ
	W5iuoDLDxesWT0FQBjeDHzfN9ILpapKKxUeGYDMt3wRQzQQ8xKuQWxL6p5NC+s9dAPNBxQ5WByA
	/k05lYKsVld6x9iYmDFCz2jyttwqvs3V9z8Rr+abyukBV0oISHBspuvA8XdsPvM7uIBe855VbnR
	LeWyYGYXEHwUFtsugkHlHahK7ARdAfGTfE/AeNbs0YLwAUdquLUJfFK7Ba4gLMG+FRizmEVySzc
	OuMcXhcEJrMhvWwltQLwrZ4pOOYyLG5CM0540IoWgxhnH9TjJJRuXhBG2+TDmKkh+LbNMChl7Yc
	TRLKu0bL9hvZWX747z+ieuusTuHsEv5eSCewxI=
X-Received: by 2002:a17:903:22cb:b0:2e6:12af:5b04 with SMTP id d9443c01a7336-2f47c4e7f37mr365285ad.0.1796930460487;
        Thu, 10 Dec 2026 11:21:00 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1b8d635sm34959b3a.18.2026.12.10.11.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:20:59 -0800 (PST)
Date: Thu, 10 Dec 2026 19:20:55 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Nicholas Giunta <grahalt@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-api@vger.kernel.org
Subject: Re: [PATCH 2/4] rust_binder: add support for thread timeout
Message-ID: <axr7l6InUwufr8o6@google.com>
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
 <20261204-rust-binder-thread-spindown-v1-2-8702c42d4437@google.com>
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
In-Reply-To: <20261204-rust-binder-thread-spindown-v1-2-8702c42d4437@google.com>

On Fri, Dec 04, 2026 at 12:32:47AM +0000, Nicholas Giunta wrote:
> +++ b/include/uapi/linux/android/binder.h
> @@ -259,6 +259,14 @@ struct binder_extended_error {
>  
>  enum {
>  	BINDER_WRITE_READ		= _IOWR('b', 1, struct binder_write_read),
> +	/*
> +	 * Configure the per-process idle timeout in milliseconds for registered
> +	 * looper threads (BC_REGISTER_LOOPER). A value of 0 disables spin-down
> +	 * (default); negative values return -EINVAL. Very large values saturate
> +	 * to the kernel's maximum timeout. Non-zero updates apply to subsequent
> +	 * waits; resetting to 0 also cancels pending spin-down for waiting and
> +	 * deferred threads.
> +	 */

nit: if you want to document this UAPI, could you please make it more
consice and hide the implementation details? e.g. "deferred threads"
concept.

>  	BINDER_SET_IDLE_TIMEOUT		= _IOW('b', 3, __s64),
>  	BINDER_SET_MAX_THREADS		= _IOW('b', 5, __u32),
>  	BINDER_SET_IDLE_PRIORITY	= _IOW('b', 6, __s32),
> @@ -438,8 +446,10 @@ enum binder_driver_return_protocol {
>  
>  	BR_FINISHED = _IO('r', 14),
>  	/*
> -	 * not currently supported
> -	 * stop threadpool thread
> +	 * No parameters.  The driver has determined that a registered looper
> +	 * thread has been idle past the timeout configured via
> +	 * BINDER_SET_IDLE_TIMEOUT and should exit its looper loop via
> +	 * BC_EXIT_LOOPER and BINDER_THREAD_EXIT.
>  	 */

ditto, please keep it consice. Look at the current explanation "stop
threadpool thread".

>  
>  	BR_DEAD_BINDER = _IOR('r', 15, binder_uintptr_t),
> 
> -- 
> 2.56.1.915.g69d5ec7298-goog
> 
