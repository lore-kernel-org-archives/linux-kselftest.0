Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929909;
	b=iLopawuWSd2qyZRh5PrlPDSl7R2JI5Jjr355kcaCYm4yjm2vmXnw6trNQr8JM2XmIXPO
	 nqgrcmhM6/c1l4B0TwUSbWmd1LPzSEbRV+9OYQQVAKfHqUsajQafiPlLGbUgC7v0Y7Rv5
	 4UsDe/L0B1xu7l5uiGaqs+om/rE6qNE5hAbgfSdTodKmkUDZIqkB9RVbTPKcq3W8S3A2d
	 JyZWtP1t+ow3Bksp+aRty6EYr4TC7fjAl4nBhb7yoHXDASagSq7mvTKZaS6tqtLrpRApv
	 Gr9WicuzLD/iZD3QsXl+PVVf0C6GrWwK0K7gfqokIxO5e8oaNOBgmnjfto/wwZ1HO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e83eectt2zxqw4bHGLkp9ryugDQ0Bp6TaBrlx+3g46Y=;
	b=IcxvlHIDjuwYjlWuskxq7nYyGzs21ru4Jyg9SctH4p/zpdnS6TulJuNvkCc5WnN4RlZf
	 k41tXOm9LCXVkXQfMlTFq/l9Xqr9NF/SaIu32t31ikeehO8jqmaFx2yfbZJh95GwAKURw
	 D6lvp8NFeY1XUWweLDV/xBwAanSPbJKjv4I2Aa2iZBe9MxHMVARbKNfxzs8/ZyXoz7ilG
	 uTpAkIiLvPVGQ8F8/M5omD658FSjmAsJCSNVUBCrgXRLGYV6xp+rHXzgIbm9XT1JsZI5Y
	 mZcIqxrbM85khbIiCI3b6xvDoQbZqfpQRV5NISKttYyWwEQyETFp7bjXd1dXCn5N/Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X6lQMdZy;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26B8606A32E
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 19:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26B8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X6lQMdZy
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f048bc09d7so7705ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 11:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796929907; x=1797534707; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e83eectt2zxqw4bHGLkp9ryugDQ0Bp6TaBrlx+3g46Y=;
        b=X6lQMdZyhQioNqJ4UZ8JkZ2koVvjlLkSmhXSRB4xWjeTuDtmD5EmoRQQZDNN3YwXnX
         8XgDAj9t/u1U+ioQkvZawb/8xZolw2NVKh7oaIHeXjCrnkTkVjIokOmh4/46e9Wje9uo
         cLLPFQrVqphAEUpbK6o5YZoOGrTnVnh/LNLe9DJDskK2ELtqybnnUNqRvgJoKEKPOrS3
         Nh4rRu7y4mjtzAToY5DoKSDXwnq+bAq57zYD5atT4lkjmr4rgxMVIDPzvwRJym0tvVC8
         dClWEVXGQgQUnPzee8IOeceXgGTN4ywNRBifEBbRe8van+tFZygw97u2k5PuXvWhCT4A
         O9aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929907; x=1797534707;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e83eectt2zxqw4bHGLkp9ryugDQ0Bp6TaBrlx+3g46Y=;
        b=Pb3h9Gj5LPOHVP7j97Mu8AttK7eAp8iWTg2tsIyPVN3F2USzcVaXRONliYVKNhEniq
         4FuvhVVnnu+z4BlgdWiI6d7/1z7t8xAI8qWrZSlQAvLUIf0tEHqx/uhkVltyNkIWlHpm
         8XYo2h55tYDtVzK0FAZIraLurMfPSk6cJ2irykzQl1hLss8p4I0+vfboOSntoHYXvjcu
         fsyJ6Rek+faJqutaAMWkCi0xwYLKcB57zccK21rLWbOW3VbRjysbn7wFoLCoik0+u4iD
         wQDrbaUJP9eOiAaf2NIlrkqeUNYb2e3K3UFDTsOwNaBw5vAjO6zys4BylPlRY9lPZfxL
         3TVA==
X-Forwarded-Encrypted: i=1; AL+hErFQ1Qt48RwMMxsbc+D+9RUB8e7Bz3k9AFlH1YXuXpJX97K3svsoYFJcXagnTFTxoln8zwRnOVt4zJCuZXru7nc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2hXVB8J5qPMle2jLxAtC3RN+3UptZsB4FIuqq7acd3xzXdFRQ
	ZrIMY3gVywGxJt3M1epnV8eh4Ump/NJi36DmjnOC9GLVOGgUCQ09gzoaLvler56aJQ==
X-Gm-Gg: AZFdTZeh9r3GGZw0sv9vboCgizeWBSUa9uPjM6El6WN7CBGxDD3XnGLPE2HwvIWovJF
	VoAsIsTyqXEJoxBYOA4PkCAWXi2KGZg7XsF+OfmgjgQEVrSrWrXi0dq19N3oFU6TH6ibnh87jPC
	vBLAzGSjDn01okFq3NEN6ggZgQMDsqkHmgz//hqVP/wZIVK7V6YeNjrAmwQK73U9dRi7sQ77Tx1
	AgazK+XI8clOZFUA4DhDlOjlwb2dsQxGzUiAeimXvfBLKjdwXej14ybHVbWaWMgtJ8qYL7bVDuw
	xLu9DxtwFyck/d9yS27FtnX3KMmK6/vKjQgLjD+EVxwVx3JNhQ8CLNymI9xiCXEtsgNTjpNbGnI
	6/92utIew9jq57dx8rwyFxX/UqMwyrOOPo+KvujrEUFW/UTRAxjw5UASc86NUPEBCXTiID1tbVy
	j5O8EFfp8nkIUode0s5j9t2qRfvkbNiHtWz3NNQiiXeO2F8LtaY1y0H4DPu8b9Y4YXtsNK1FVlj
	tHolM2IEyHvY4TOSIXIQw9zgEftiw0u4ExqMj4O0sEnoLMMF8L1dfgxSny1PJ5cOoIfVeUQWI+V
	mSWAhszqrEo//wVhuc1X6OLzmVQnhyOud8N+BaFaJ2oWVylfQ+mPhW6Beei8bosYpV2kWP8IecF
	QkEAr0dB8k09zp+JWs+AEMIDYvpWwGdbm4t6TBHkrC6PDUHZfXsr5qbGOIWhd16S32fVefEc9PF
	J0jAqoNE9uanU9N8ztMt9lwLSK+7rSzoV7+R8BV0SXlw1fezrvsBbdM4weQfAP6K9fAeAEgV7kx
	46SRzM6HEDxFoYvmA==
X-Received: by 2002:a17:902:d552:b0:2f0:a102:c16e with SMTP id d9443c01a7336-2f47cf48bdfmr310405ad.18.1796929906492;
        Thu, 10 Dec 2026 11:11:46 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b957d7f4sm243016a91.14.2026.12.10.11.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:11:45 -0800 (PST)
Date: Thu, 10 Dec 2026 19:11:40 +0000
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
Message-ID: <axr5bEyVO41Yl9Ne@google.com>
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

Please drop patches 3/4. selftests/binderfs is not the place to test
this feature IMO. The amount of refactoring needed also proves this
point. Can we please move these to internal libbinder tests?

> 
> Base and routing:
> This series is based on char-misc-next, commit 86266f137b5c ("rust_binder:
> fix process leak on proc file creation failure"). Patch 1 touches
> rust/kernel/sync/condvar.rs and Patches 3-4 touch
> tools/testing/selftests/filesystems/binderfs/binderfs_test.c; if
> acceptable to the Rust sync and kselftest maintainers, Acked-by tags
> would allow the full series to go through char-misc-next together.
> 
> Testing:
> - scripts/checkpatch.pl --strict (clean except for the expected
>   Assisted-by: tag), make LLVM=1 rustfmtcheck, make LLVM=1 CLIPPY=1,
>   and make LLVM=1 rusttest (6 passed; 0 failed).
> - x86_64 QEMU+KVM with CONFIG_USER_NS=y, lockdep, and KUnit enabled
>   (CONFIG_PROVE_LOCKING=y, CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_FREEZER=y,
>   CONFIG_KUNIT=y, CONFIG_RUST_KUNIT_TESTS=y):
>   - rust_kernel_time KUnit suite passed (2/2, covering
>     Delta::to_jiffies_timeout()).
>   - Full tools/testing/selftests/filesystems/binderfs/binderfs_test
>     (binderfs_stress, binderfs_test_privileged,
>     binderfs_test_unprivileged, and binderfs_idle.*): 3 consecutive root
>     runs (6/6 passed each) and 2 consecutive non-root runs (5/6 passed +
>     1 expected privileged skip each) with zero lockdep or atomic-sleep
>     warnings.
> - Cuttlefish Android GKI runs and Android binder integration test suites
>   (default-disabled regression coverage).
> 
> Tooling disclosure (Documentation/process/generated-content.rst):
> An AI coding assistant (Gemini) was used to help review concurrency edge
> cases (including sole-ready-thread timeout deferral), refactor and write
> the binderfs_test.c selftests, and draft commit messages and this cover
> letter. All code and descriptions were reviewed, built, and verified by
> the submitter.
> 
> Signed-off-by: Nicholas Giunta <grahalt@google.com>
> ---
> Nicholas Giunta (4):
>       rust: sync: condvar: add wait_interruptible_freezable_timeout()
>       rust_binder: add support for thread timeout
>       selftests/binderfs: extract shared namespace and mount helpers
>       selftests/binderfs: add idle timeout tests
> 
>  drivers/android/binder/defs.rs                     |   1 +
>  drivers/android/binder/process.rs                  | 110 ++-
>  drivers/android/binder/thread.rs                   | 117 ++-
>  include/uapi/linux/android/binder.h                |  14 +-
>  rust/kernel/sync/condvar.rs                        |  47 +-
>  .../selftests/filesystems/binderfs/binderfs_test.c | 862 +++++++++++++++------
>  6 files changed, 881 insertions(+), 270 deletions(-)
> ---
> base-commit: 86266f137b5c18d477a2df8168149203852b037d
> change-id: 20261028-rust-binder-thread-spindown-414875686392
> 
> Best regards,
> -- 
> Nicholas Giunta <grahalt@google.com>
> 
