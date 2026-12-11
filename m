Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985393;
	b=hNBDzYhvMI5R4pzoLq6+nddgrPKgg+od6HmaHrCuYqmsGWginqAYoicPfJ0Xi97Y4aBD
	 LjxqZCsgezD0zIqTFdz3VkmL859+SxlH2MJubrEkfZ9vTMoP7S/RixGDvheEhDdHqoHgQ
	 X3da0ajASJBHiXiMWLXPQmm58U4BdtrYK7z26dBdyjZ483rEr0rTAxmRU/b08uNAz08/w
	 x9DOgeDQdQ1+4EDnFzXSqffwz+OLRVw+3hWd6emhMB/nE/sjOGSJzJ0I4T1ixKLsWe1RJ
	 Pvb2n42ARx0HLjNsAfSBLTkagc/GaZdaUhq9mYfVcJ83KttBvDW7mpivG2pudXrztIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
	b=SET63tzxEOFLZJEzWJ7OrDEbzuAkidhkMLPFzKLCLoNZKyUzO1TXryfFpHnwjJgrK86o
	 om9uo9S6wt5X8pz3HHnrDdK0HS04dslZt0gC/AJCAY1zf13vzN0TjRx2qqKrR0wIIE8pO
	 6igKx9UGQ0SKzq5nN4oyLf8OFRP35hn0krcKCvEgMoGXuEpeKeY+YXalUjzL/uq8t7zqz
	 h/wgw5PasJJrLhNz4+Qyq/Pc9OwPP9TYRnAm+37HXsIMrniw6LG9B7FADmtKkXzlS/hrI
	 MN2wY/76xkfb2h0q+EhySu8y+AOdVcAUjooT++nC9zgnPLG0nMfebUSYoTP4l3QpeDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=an89HEV7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32B5606A327
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32B5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=an89HEV7
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so399820f8f.1
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 02:36:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985391; cv=none;
        d=google.com; s=arc-20260327;
        b=G0sI9dbsxs41z5R5h3Wg60G/b/TCN6VBBE0za+gubS5Z/hCmB4G51vfa9PK1Cfs4z0
         JGEi1jm+vOUqo/ZOcatPGyHgJny9ZgXqWCURIxXa5W3LOBq6bLomsMSsjlcj2xvAG8jC
         K+INBcSyCShCrls4pKDcDAv7H+ThBRAAab/wlark1wlbnLdVNCHOZwGGMnnNdSSxtLMh
         7Y6fCichZtulQkvR7NnZyT8aP3n8Wt191RLod9j4x08ctzps217Is3DORQs/+J6DWnHK
         zNfusxFQ8QHUAu9lfOlSMadQ4/Hjk0AqYQV1X4A33FbtJ2Q8BEXL+otH8SrgENA4966r
         fWog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        fh=I2ZNppbtA7By2zQOKTvb55grGkpQA+rm8grXSTde8fs=;
        b=X/tJ+2AoT1fB8jCgYsLl1GZE/v5nnED0VXemVaBwfWt9fZpB9TEZz+GAehVOAgnKRh
         d5OMfcor/PwHdNfHhhN/f2sLO8P2SF38an/m2JEd/V9At7j8HAlz5sL9iDVTn6//7qzR
         YZ8zZ3iEvXGQ/7WKlOKg5InsJlPrZpwu3lAaM10T+XIzTZbspIVfBTtBXNle7L0SmhRf
         mYxSV2rmkUrHX12Xk9wPuD/qn07NxxhwjQL/6TgMePbQF365MURO+ES8KpvsHsIeS3Y0
         25XYIQvNuOOtSHIvXGPsejQjc6cg871+bhUrwCVmMbwhPrTVHSkizje+VaZiDswqF2Hc
         EgKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796985391; x=1797590191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        b=an89HEV7bO1WpUANLLGQ+my1vPVHiO5MvJJrhZfnN/U8w/9lsLJ/85pBRQxtgXpqWJ
         D+rejOiolt85i/nleLGWkl+UetUApR0SiXgR1fNRKclncUtQgzUymWwgraeu3UvV/ZKz
         0NnnuuwjUNSJTSsKUKFbJ24KbVQzhaFuXEdlGmuqvSLyJzF3768WYh6UJ4e2C9zgCRu2
         9HvpetC+2uBBl013UHpmCeY+/YShH55K4R7BWb9ayGQp84mUIhDLaeiOVGxGyw8BKlUh
         7JW+LM9QzQ0QrUkmRmSGCfhLdxR2tm2INGf8rLIc2ebZn+m2A/ceHEK3g6a3zq7zKjDd
         FT2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985391; x=1797590191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        b=r6Mz1As8AA9+e+x7kHyg2Dyk8VcDlrtlBKwhuXbodbe3p3FOqP+E+cdvDfcyvVQObf
         XgauZdi7WEq+7VFc4csnQ5mY3Kd4a2yOGutNJcb4rOAkLHwB9TaP1Gbk9OqzZpEDrTfB
         Ohhib5bB8hYfXoiUb+PZZWMAueFv2EaddpFqI8yeJjsxacX/XdIPIn50/D/OuE4Q4LPY
         4HpSiJtDrhTKcMVOBOjny5+LYTudoq6E+HImLY6MkLfkImy1tKED/2gNCAqjUZqYXH3o
         1BiDfYyps6TBgkWQh85ME/EfhhFtmEZ8XLS/e8vmYEOGBOkcBBohBhv87I5PhQUVtpdy
         zssg==
X-Forwarded-Encrypted: i=1; AL+hErEagg1XLHlKk9Ci0O73OyD4UVkt8iLUKtXjvM7WSLX/3etogmRT2H2gO6HfzrVCKI0Ehg2+osviBjxoN9/tO8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6kZ7Z80zofCGCcxt4D/jviaKOzRZYImXeEglGXDml9AwOduNL
	G3wca0b51NGmVSDsLZ8DrJMA6nY7AosrgcuxUk8W8vDLxjeHL7E1qlcj0TxH7U9KHP72a/9MG3G
	I0k/ueJXzCu1Dv2bcXr4rMI8ld+Y781g/LOoNnuVe
X-Gm-Gg: AZFdTZf/eZ1GSW7Rd4EIclnO1uEXqDGixJYYRBhkA90C/yBx6yE5B29d/elCTW+5ObZ
	onIcVm0khc6jm5dWWCTU+gutjiuVJKZa6Hb64uIrOzBz/Zrhse8GT77Du0IP8ZT/9nOiN7QG1jG
	f4J4uPi7BTQZ7BIXqDEwJVnukAM1PQObriOiPVOYOz3GJz+SRpuDEt2jefHgOddNKZDjLN2UhQ8
	FoA/UHm3/+7WdhtaoVOyfC9P8HRXhvfPtJoX5nT0lIA37NosxsgNbXj0OxlBo3hRps875dxUlf3
	NyKO3nsybRErCfu9nNKwV/cZ137hMpU3vswPm2OHUfKwm0mFGsTDaCtsxELEsUkkehgm3/z3pQO
	NC1GmkzSbJbMcTfWpVp7oY4F0nzWduxbIy1Ra5ZelBwLZCh+023A8Vm5uyEoXO2NMjCPjlKHQKE
	G+2Dpd1LwR5j5sftmDE9mTqYXwO7BLFW1s/9hTb7cd6wXmq49BCKGMHNG1fKCrYmFXPA==
X-Received: by 2002:a05:6000:2287:b0:4d3:3bd9:9b4c with SMTP id
 ffacd0b85a97d-4e33fcb958emr3647911f8f.30.1796985390318; Fri, 11 Dec 2026
 02:36:30 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
 <axr8R-G6JCn_eRkg@google.com>
In-Reply-To: <axr8R-G6JCn_eRkg@google.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 11 Dec 2026 11:36:18 +0100
X-Gm-Features: Aa3M54o6H_BGQlvMkXpugs2iAQ-0rS-F935GwFUtZK4EdCUsCcdvgFOeSGW5fJs
Message-ID: <CAH5fLgjkO5s5-zXG-3M5RYg+C8+3ixtsOXno9TFwsZBhx=p4gQ@mail.gmail.com>
Subject: Re: [PATCH 0/4] rust_binder: add support for idle thread timeout
To: Carlos Llamas <cmllamas@google.com>
Cc: Nicholas Giunta <grahalt@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Lyude Paul <lyude@redhat.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-api@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:23=E2=80=AFPM Carlos Llamas <cmllamas@google.com>=
 wrote:
>
> On Fri, Dec 04, 2026 at 12:32:45AM +0000, Nicholas Giunta wrote:
> > This series adds opt-in per-process idle thread timeout support to the
> > Rust Binder driver using the existing BINDER_SET_IDLE_TIMEOUT ioctl and
> > BR_FINISHED return command, along with kselftest coverage in
> > binderfs_test.
> >
> > Today, extra binder looper threads spawned via BR_SPAWN_LOOPER remain
> > blocked waiting for work indefinitely even after bursts of IPC traffic
> > subside, preventing userspace from terminating idle threads and
> > reclaiming their resources. With Android's libbinder default of 15 max
> > threads, this can leave up to 15 extra threads per process parked in th=
e
> > binder driver.
> >
> > With this series, a process can opt into idle thread spin-down by
> > configuring a millisecond timeout via BINDER_SET_IDLE_TIMEOUT (defaulti=
ng
> > to disabled, Delta::ZERO). Only registered looper threads spawned via
> > BR_SPAWN_LOOPER are eligible to time out; main threads registered with
> > BC_ENTER_LOOPER and polling threads remain exempt. To keep at least one
> > ready thread warm for incoming work, a thread whose timeout expires whi=
le
> > it is the sole entry in ready_threads defers its timeout until either a
> > peer joins ready_threads (waking it via notify_if_deferred_timeout() so
> > it exits with BR_FINISHED, unless timeout was disabled at runtime) or
> > incoming work arrives (waking it via push_work_inner() to deliver the
> > transaction instead). On timeout returns, BR_SPAWN_LOOPER is suppressed=
,
> > and Process::remove_thread() decrements started_thread_count on
> > BINDER_THREAD_EXIT so threads can be respawned when demand returns.
> >
> > Series overview:
> >   1. rust: sync: condvar: add wait_interruptible_freezable_timeout()
> >      Adds a freezable interruptible condvar wait with timeout so Rust
> >      Binder threads can time out while still allowing process freeze.
> >   2. rust_binder: add support for thread timeout
> >      Implements BINDER_SET_IDLE_TIMEOUT, BR_FINISHED spin-down,
> >      sole-ready-thread timeout deferral, started_thread_count accountin=
g
> >      on BC_REGISTER_LOOPER / BINDER_THREAD_EXIT, and UAPI docs in
> >      include/uapi/linux/android/binder.h.
> >   3. selftests/binderfs: extract shared namespace and mount helpers
> >      Factors out duplicated userns, binderfs mount/unmount, and
> >      binder-control device allocation helpers across existing tests.
> >   4. selftests/binderfs: add idle timeout tests
> >      Adds FIXTURE(binderfs_idle) tests covering default-disabled
> >      behavior, ioctl validation and runtime reset, spin-down/respawn
> >      cycles, BC_ENTER_LOOPER immunity, and sole-ready-thread retention
> >      (with automatic SKIP on kernels without idle timeout support).
>
> BTW, I'm not sure if this has been discussed but do we need an
> /dev/binderfs/features/idle_timeout entry for userspace to determine if
> the feature is present on the kernel? Or simply failing
> BINDER_SET_IDLE_TIMEOUT ioctl would be enough?

I think we should add the file.

Alice
