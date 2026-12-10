Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930638;
	b=F6Cg6jOi3bzq7bAnwIHRdb00Q0EpNHB8LFMBUCozw33h1NADDgFU1rRcO/0qRGcPSfvY
	 ebStcQ7A4EOStXMcHzwFakp/2Hi+H8TtHcLinRORNDAR97IOD3XiGlvBsY4IZUGRLWuyh
	 yuuUys1jm1tCP9STc9Y+bhD5GWfST+978vIaEsCaA956tsfSRgChWKtc6BaF+5jdczhvE
	 3jh2AI20lWlbXLa/z/7bcZM8rev4MA5S3s9JkRQ5dHoFmtTiXVDH+zLpH8rAKZ8qbaSUz
	 kMPUixZl7/DfM4fJNsEF+l4H4OS+xUQsbwiybV2+zB8LnQvxEdOvGSz0MT+iANX2GKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
	b=qe7y2XTzNLOpP4fojpkavXSXPMLxRl7nC4LCCuzMIfjL5RqG+qzY65VUZdAMw40AAR8S
	 DT5jhmvFANv8h1F6ieJKNkZIWq5ksmjiQOFDw+bUodq33UPHBH+H7B0xgRoEIUSKPoebj
	 iZd2iVschMMId0nvHc68vd4i2xl798V8WvWyejNasm+Rm2G/SUmaMbcm1YNzLxYgejJXj
	 ErKqthJypbG9Vx2m5CdCRA0Avgf60CfzkFXPPbCF25U4TPu4F3Sw3M0pwiHnZVDifLMxY
	 PzsUggfErVIlnLW1Ka0e291wUvukJwlA1et97SREM/m7Cf/5LZ9dukg4xigO+GykExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlxDcbfO;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7761606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 19:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7761606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlxDcbfO
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so7625ad.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 11:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796930637; x=1797535437; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
        b=HlxDcbfOQIl03ETK8/AR3CulJTuYdNAhSvZqoiI6f7X+BD8lOy19ybfk2jlDg7Hn+p
         ksPpv6jaOVDJjmxVbTrORU14caLLnpxnJ50kxlThBOPtG/ENilEp/hHUgnTV8d9QZNyy
         yRXn/Zvx5pz1N2sr68zokA0hkhGF7raop2JRkd5v8b2+qrsg8AF834kUh0y6vmD2Tfke
         cXU+Lmuzcqw8fFImigs8SQL9sh/Tnc6eHqWC+2Xb9Ym5SFbh+5lOgvuoQ6LpOcC5VGUZ
         UcwUF3al9KpagiJ0y+CZ9eJ8RBlm9cVZwIiA7BJe250TDyMVN1baYs5AUi/qYF1VKT6E
         g/7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930637; x=1797535437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
        b=IITL+2bqJzThEU+/nUEGnSvcArHT9ykMEXZiGqUYOAwzJ7+BkxZSit8txV2H6Gf5Ab
         YJQVkUb8qOdOQcbDO9H7tIo1nPFkCGgvBa514lQCXOMQRq5dFYwH/uy0gVFuEZ76W91I
         CGFf4lVo85w1+EmV4mvJ+x4RkNMsWWu+JGm1hHSmpHvRurvWswWbuX6PtdzEwns5vbB+
         FGl2bf80Cix0n9PCPB09v+GIz4WY6H1ZUAff8TqjL5WnVje8h4spo/RGjkLV30zV/VpJ
         DC1my6QF+8fgpVMt3CFepYddbW3a//vIwMz/OzOTyB9jZlxwhLwD5ribA7JXIyxYOtr+
         MBmw==
X-Forwarded-Encrypted: i=1; AL+hErHxNhpjGl+yYLKgG4e7iF189JxUZxXUWaggTNeT9zvYvUkgi778ZUGiXzHMqAngk7aJ8x6QpRpY9mRVVlsV9SA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZfrd4DAvgC1/uKCDarNZXXQfdacwlsIsD4DBYWXB2he8WefxL
	I69ykhjmcKIK8zK9V4aqj5Pc1LvfF1aIiUI7aMGdOtqPehAIRT9CYTlqeU7ZVkKDgw==
X-Gm-Gg: AZFdTZfNvtW4icNdPYPct9mkHp+9VuTISVNw5NVrXKpi4lOXzA6nc++csLHYOK1RDG6
	LcZaH+STLAXGcNy/Kgw4D8raZHxwqCbZrjP1tK+ovxiya7uFkEHDc5KyGKQqCDEtp0qc+Uc8Dy3
	YpTE5/VzzMFtqtlgS1iKiYLH0/wHjia5bXxHd46xR9UPZ1X8b2ER5kGywHoQlNKK1sI/nj6aVNc
	VgL8bjocmvtp33ErAzgKZe7+EU3rs5FZ1Q9oMpH+yGsKxRB+2c1oEo4qEzIMmwqzECe5U2pJgIu
	GSWEYTCZ1/OkuC2zCtn+T88dG213v7QLf7cp4y006JplzFgc7PM5TBYQNkf9zULDo9MgnBYrMhD
	K44/HQkd8Pm5ueASg6JnG5lHQeLbLCkehGm5qn+xjc2al8OmR1KhG2K/EOsXgVIlzieMdV+G+lj
	6G1spgGPQrdHjw8RdQkwfJQVaXzFMmo7lPRnmM/JZwA0mOXUbfPHvVwiKz6zWYp214fYNSDxy2R
	2b+Z1LkiIFNRJz1dGCm/VZHmCmzxJ7cs1guq7fs4bq3beIXOpqGRXi5mPk9nM50/UDLxqC6aFS+
	K7+2s6VH9BJZyF3+ye2RwfEGwXpGiQrId1Kt4trfhDc310ZrXzsRiusr8Tk/nZoAuG6X28zIwBU
	McpPvrPsSle6diTdBRCAjzatTEW5LLROCOFqedAQXwvqgDWA+5cMYEIjShCWfWWbPtdXh4Zp+qe
	LcemdaA53pTZnXDT6xtT7y3O5RII95JRkOItODYDFvQUQl7rOVg51cxUDHVTKDq6JFTHVW2GGeJ
	NSscJSjJmQoC9XqXg==
X-Received: by 2002:a17:903:2410:b0:2f1:b8a0:2238 with SMTP id d9443c01a7336-2f45bd0e838mr3426095ad.36.1796930636905;
        Thu, 10 Dec 2026 11:23:56 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b9382a6bsm338291a91.2.2026.12.10.11.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:23:56 -0800 (PST)
Date: Thu, 10 Dec 2026 19:23:51 +0000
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
Subject: Re: [PATCH 0/4] rust_binder: add support for idle thread timeout
Message-ID: <axr8R-G6JCn_eRkg@google.com>
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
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
In-Reply-To: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>

On Fri, Dec 04, 2026 at 12:32:45AM +0000, Nicholas Giunta wrote:
> This series adds opt-in per-process idle thread timeout support to the
> Rust Binder driver using the existing BINDER_SET_IDLE_TIMEOUT ioctl and
> BR_FINISHED return command, along with kselftest coverage in
> binderfs_test.
> 
> Today, extra binder looper threads spawned via BR_SPAWN_LOOPER remain
> blocked waiting for work indefinitely even after bursts of IPC traffic
> subside, preventing userspace from terminating idle threads and
> reclaiming their resources. With Android's libbinder default of 15 max
> threads, this can leave up to 15 extra threads per process parked in the
> binder driver.
> 
> With this series, a process can opt into idle thread spin-down by
> configuring a millisecond timeout via BINDER_SET_IDLE_TIMEOUT (defaulting
> to disabled, Delta::ZERO). Only registered looper threads spawned via
> BR_SPAWN_LOOPER are eligible to time out; main threads registered with
> BC_ENTER_LOOPER and polling threads remain exempt. To keep at least one
> ready thread warm for incoming work, a thread whose timeout expires while
> it is the sole entry in ready_threads defers its timeout until either a
> peer joins ready_threads (waking it via notify_if_deferred_timeout() so
> it exits with BR_FINISHED, unless timeout was disabled at runtime) or
> incoming work arrives (waking it via push_work_inner() to deliver the
> transaction instead). On timeout returns, BR_SPAWN_LOOPER is suppressed,
> and Process::remove_thread() decrements started_thread_count on
> BINDER_THREAD_EXIT so threads can be respawned when demand returns.
> 
> Series overview:
>   1. rust: sync: condvar: add wait_interruptible_freezable_timeout()
>      Adds a freezable interruptible condvar wait with timeout so Rust
>      Binder threads can time out while still allowing process freeze.
>   2. rust_binder: add support for thread timeout
>      Implements BINDER_SET_IDLE_TIMEOUT, BR_FINISHED spin-down,
>      sole-ready-thread timeout deferral, started_thread_count accounting
>      on BC_REGISTER_LOOPER / BINDER_THREAD_EXIT, and UAPI docs in
>      include/uapi/linux/android/binder.h.
>   3. selftests/binderfs: extract shared namespace and mount helpers
>      Factors out duplicated userns, binderfs mount/unmount, and
>      binder-control device allocation helpers across existing tests.
>   4. selftests/binderfs: add idle timeout tests
>      Adds FIXTURE(binderfs_idle) tests covering default-disabled
>      behavior, ioctl validation and runtime reset, spin-down/respawn
>      cycles, BC_ENTER_LOOPER immunity, and sole-ready-thread retention
>      (with automatic SKIP on kernels without idle timeout support).

BTW, I'm not sure if this has been discussed but do we need an
/dev/binderfs/features/idle_timeout entry for userspace to determine if
the feature is present on the kernel? Or simply failing
BINDER_SET_IDLE_TIMEOUT ioctl would be enough?

--
Carlos Llamas
