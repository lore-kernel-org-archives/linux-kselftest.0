Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018962;
	b=ElqFZZ9ux0nC6GAiEqG6UWj0E8aTbVOQnl8YYGdrXGVq65hXfuh0YxpnZJ3hXzbOmRHp
	 3LFDrEIVrqERS0qpmYt26kUecfvB3sM6WHeY1/7nkBUTWsO/hZNS46trIqRDjtDANSadj
	 9XUbHrhi55sW36qw7U+OxwB5Yl8hV0aGxjzfTgux+ZCLrz1oeHkFNA30V9hEc7Ag5gRYE
	 0dwcGoQurj65T+/ypyxSCu6Yt4+gYaxpdId0mZIioj+mpmAYFC/RAZOzLslOjQWQoBBuD
	 fOjbvRUyOpqMSPIJMfd/gEnN2h7ZLkr+xOhUU8OatTYbkv7amuWBNTPEnwF129pAqmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
	b=GTNASB1Mhjtosv90uZLWMd3+/B/R+mCAul68Jiel4n1/5+vRaC1aTinZBsD2uN5npkrW
	 wWNwfgnEMgDMJRCRom/dwE/43Y8RvP+AAYKea/D9pWgfY7mJfDO3lrzHqoAS4os9uP8br
	 Uk1zkX01Zarns08bdzCfoWhBWkiQPsZJFo8wEZw5QUc9sqWsSn0aJmSrw9NJUv3w12GjT
	 25jmER4B+RJE99ii+4DSprJXcD5A2hV+x8lay9GUMkUh01CwWsYkZB3Q/4L7q54FalzBo
	 l7l47CV0puxAv/FtCVtMpycNKb86Ypb0ozKDykcI+vhW1E5RMMK3aodE8y9qvpbKfPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FWM35zyW;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D237606A327
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 19:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D237606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FWM35zyW
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f47b6d9f93so9027545ad.1
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 11:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018962; x=1797623762; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
        b=FWM35zyWCoYBLlRIKEGu9tSfg9L1spTKfwYHAG4xX/wpyjc0OJd/blo+wPMl/2yEe+
         bD5SjCFhTRqlCQ30F5V3WQcKGfdQO8lcSEX9oaDLbncuKjIPzY4hht2GT4QNu7hEUWGj
         a+SzOH6zK0c19rD5uqlwqkVbHK3oNDEcuTJIfZf85MNdEclLXtQDQspfgAMPcKV51jEU
         zs3jHvaj9MBFMDdf2MpKFCgYRhYUVfMJJV4XNH21WbEfBCCOMMxK86NhSpGBqVEgZ3cb
         ihpkCjQUC8i0KasikdfmoxXsGO+5i5wxGwdBy9rMTZzWvpvheBSityMCrT6Dz7BOZQ0n
         GEiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018962; x=1797623762;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rm01j/HRCQOxlfmwqbfGWeBlcnxCtd3+jnVMUg7e140=;
        b=Jc1Tb3TIwgZDr9XDxNaLeCYjynuetHJ4VMFtDw4yJTEijg3sQ0uIYM2CbETV5PXVG4
         ZM3M2MvSwRP34uclYofXZ2K5rYA8NNqKXKEeBT4OgCl7R2tNe84h5My0yZd7F244EFbL
         J1SgA60yulE39+e1gqWJy/7eCUK8z1KT76+jLxsbJoeqHgo/2Rik6WKwYOons7pQejq1
         PPl4bYgaO3IU129W0gE2bYzFAHrfDxYtvXn0WTUlbYvTOt6NflEC5/07p5gCKyk2XoN3
         l6BysppAsE3pbGJKHS81TzfcYT42Gv9DG5WhHrQVPuHc1qatrmKz4dDetsPCF1CC6b8z
         H8Bg==
X-Gm-Message-State: AB4q+uGtzBQFcblgmbCJQIKXNPHLLr5hrFdf4vMU82g5aaV4tPoW5Rgz
	cenxeOikohTMkYEprTvniuzn2tjxZVe9lgWH/5sDEwWNa82nGgh8dLNkb7kBVZcivQ==
X-Gm-Gg: AZFdTZeDFvMLNienPztuDHGbLh1+OYXvn9qDi9Q5TdK7QJzhsa5BGXdwiToSOr6/2qV
	B2RVSuUHyUcZlkciJJnHl0I6NTiXQWRMje5DtqsWnGPmEpmEkKOt+tSPoZg39Dra7DRRLhiLCII
	Isuk9uwZBZ3X7e09p294pufE6WS5/fL+0dmIs3svxCkXmz0iVDeIcluP7/5dUYGU1xIZk9DySE8
	r6tp8HWulg5wKswmLr0koK/C+Nl5nr4bioyo8YQleIEDeUHyS2kEaAgRKexdY68aoSUsYHtYBGn
	jQ/w7Cpi/gibJOFnWnChfe+ONlUI10+Y5vLZCSaVvVU3XV1QVee6EAzl4eFyHzaXzrz7B6kLgo8
	k7omjucis6Dab5vnNuQq6l69AShw8FVyiw7iJEFVVNaRhi6JlswyCc4zw1YFMifnuyEuH4ANPrX
	ZaZVpNViwn/gGydY0/tTXkrnQTEk2uM/Av9Vg172htpvr3aghU5aqWTc8hoGT12PNsXYEYeSc1B
	ienCRETMg3qjlaFYV69oCWTCJX3JRZlZ/CsDMT/VVHwZmDquCBGM7AtglKLvFzP9hPPMXXJdD6I
	hyP3ZIiSLwCCODevkLgeZM+rTmoZEFI4QOJl4So+QTYe+/AwNGAFUSqbO70eNTkgOqy7x5HjhRX
	i2P8IL9gLUg==
X-Received: by 2002:a17:903:3c2b:b0:2f0:45a7:5d10 with SMTP id d9443c01a7336-2f47b57c931mr38445285ad.8.1797018961223;
        Fri, 11 Dec 2026 11:56:01 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab4casm24831825ad.60.2026.12.11.11.55.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:56:00 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 11:55:59 -0800
Message-Id: <DNI6212UBFNK.1BMAD5VGSF2GP@google.com>
From: "David Matlack" <dmatlack@google.com>
To: <ackerleytng@google.com>, "Shuah Khan" <shuah@kernel.org>, "Kees Cook"
 <kees@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>, "Will Drewry"
 <wad@chromium.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar"
 <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Darren Hart"
 <dvhart@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Sean Christopherson" <seanjc@google.com>, "David
 Matlack" <dmatlack@google.com>, "Alex Williamson" <alex@shazbot.org>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, "Simon Horman" <horms@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "NeilBrown"
 <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo"
 <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>
Cc: <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-nfs@vger.kernel.org>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <thomas.weissschuh@linutronix.de>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <linux@weissschuh.net>
Subject: Re: [PATCH v2 0/9] selftests: harness: Provide global metadata
 pointer to allow clean teardown from selftest libraries
X-Mailer: aerc 0.21.0
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
In-Reply-To: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>

On Wed Dec 9, 2026 at 8:38 AM PST, Ackerley Tng via B4 Relay wrote:
> Hi,
>
> In an earlier RFC [1], I proposed having the kselftest harness expose a
> global pointer to the current test's _metadata so KVM selftests could run
> fixture teardown when an assertion fails inside shared library code.
>
> In that discussion, Kees welcomed tracking _metadata globally to avoid
> having to pass it down into deep helper functions [2].
>
> Since the kselftest harness runs each test sequentially in its own forked
> process, there is at most one active _metadata per process. Tracking it i=
n
> a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), an=
d
> SKIP() to work from any helper function or thread without needing _metada=
ta
> in scope.
>
> To allow clean fixture teardown on early exits from anywhere, this series
> also adds test_harness_exit() in kselftest.h, backed by a weak hook
> registered by kselftest_harness.h while a test is running. Tests that do
> not use the harness leave the hook unset and fall back directly to exit()=
.
> Because forked children should not tear down the parent test's fixture, t=
he
> harness also records the owning PID after fixture setup completes.

Could you clarify the motivating use-case for test_harness_exit()?

Since each TEST_F() runs in its own forked child process:

 - Process-local resources (memory, mmaps, fds, including KVM VMs and
   VFIO devices) are already cleaned up by the kernel on exit().

 - For host-wide / persistent state that survives child exit (like
   temporary files, netns/daemons, sysfs state, etc.),
   FIXTURE_TEARDOWN_PARENT() exists and handles exit(), signals, and
   timeouts.

I also have two concerns with running FIXTURE_TEARDOWN() during library
asserts (TEST_ASSERT() and VFIO_ASSERT()):

 1. Multi-threading: Running FIXTURE_TEARDOWN() in-child while other
    threads are still active races with sibling threads accessing
    fixture state.

    For example, in vfio_pci_device_init_perf_test, worker pthreads
    share the same PID as the main thread (getpid() =3D=3D t->teardown_pid)=
,
    so a VFIO_ASSERT_*() failure in one worker runs FIXTURE_TEARDOWN()
    and frees self->iommu / self->thread_args out from under sibling
    threads.

 2. Cascading failures: Library assertions often fire mid-operation
    while state invariants are temporarily broken, so running
    FIXTURE_TEARDOWN() can trigger confusing secondary failures.

    For example, in vfio_pci_driver_test, if a VFIO_ASSERT_*() /
    VFIO_FAIL() fires inside vfio_pci_driver_memcpy_wait() or
    vfio_pci_driver_init(), FIXTURE_TEARDOWN() unconditionally calls
    vfio_pci_driver_remove(), which immediately trips
    VFIO_CHECK_DRIVER_OP() (driver->memcpy_in_progress is still true or
    driver->initialized is false) and prints a spurious second assertion
    failure instead of completing teardown.
