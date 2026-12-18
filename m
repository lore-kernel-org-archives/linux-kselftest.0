Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797606368;
	b=48S8cTTOH1b3E594SqgdDHiIcYtBtiHVXBiKJPQBMSOy0m9N67uJhNSpGVvExN2+C2/b
	 M6IPF+7jZczG8O1VPDJgJ9R74etHo5GknLhcYMyhLLagov+uD7ESiZm2sLn3UUpiXWyrv
	 +oPPHU4oUMUOjTfuMj2eEBL1JS5SK4m95BcLleJtiUHe8K6uBSi1g9TvBCcUBZdhIOg+t
	 ax50pr1avxdeffG3UlupmUtjhsRky9b2XADpjdOAgZ44daV6WANjSFqN3wgW5f0eiSEqF
	 uIuS1/mLCD4fvbj9WJP92j4eixzhTbQwXwXY+NhpZshue4dZsueSkiF5zl7FojJSzug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Gq2BTtL8GD6us8iX0hiB8SFayTWSkEoF3G+iDN5sp7E=;
	b=EGvmmP5Ly+hfi0bP1GIRbbB3BzPLHlmLwjwQ43SdOVsrkA7nKU6X9BLK52rWDCLtiQUs
	 3+/CD8dCgU57mb1XgvZhTYK7X8mRU3OZGKCF+O5kOrY5/6dJJhAYUXjScSZtIuhJOXRxJ
	 Gyudxg2BOQan4Lpkrh6TrG59KaxkhJ1tX8gi1ZG38bGYVF25//cDCQB5dyZSHf1X9TFMS
	 tDkY+NNBFM0rypbKuULWeFNXnEABAKg6h3jjNp4J/XpYFafK7lswjkmbiaHuDKTPhiBjZ
	 Rz3d5bfIGFUqoIpug4CU5e3DFSrqAQg4DcTLmImV5k1fgapJ/Z1b5ZDbpWimfM99h1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="O878J8/x";
	arc=fail smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838DB606A334
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 15:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838DB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O878J8/x
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-923f3cc84f5so13634216d6.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 07:06:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797606367; cv=none;
        d=google.com; s=arc-20260327;
        b=htBq85e+glkr+5QmHqdr5yQ85PeFUET2C2w26u+lO5msiafVpX9gADK5kgOMJN4/+G
         Br9bRn38zB1YXhxNz/cFMm+lMNEE2abjYfHvb3KN6ooX5G5fcEVcb6CrA1lNe08r3xIq
         q8WHSb8VNXGXsMZJv8AfyTlV98DCe18TMYvuUu0qucFehUPIvUBaBbdS7agwkZygwjpd
         zasZ8yppLHv9Lr9086+sftytoPz7l6dAeeSDSIZYt+ERCWu5/YUI87iCBNod3Rqk/kre
         JY5wmfsnywYIkDB/hqQWOiSLL/Cdao2WXC0UPcIMLl2Ofg6Lj3QNs1592a2++JJpGHtp
         OoHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Gq2BTtL8GD6us8iX0hiB8SFayTWSkEoF3G+iDN5sp7E=;
        fh=oBb3G0+LWiMiAW7WtDA2II+gBW5H7OhCpfXLI4X5R9M=;
        b=ReiPyA5mtclTpjd7/48ACjGZlOuRFJzneIyZzJcfAcQ2w5mlqbL6lcD35md4mzRq1z
         2iRKwUaqfIfp2JQObfbqC88Umh8XdjuPaC/OWPoijcCrZ1zu38thGRKVL0XqRdRjw1t8
         9qRx4/H8W18Z2pT1y14t0h43+5whKcAwYT0VTJnXZMYCCeobTy1DwqLM8bBEsjzp0aMN
         xALBODPi6zA7xpll2OUf/IaqSXtGJ03usgK3RSoOBPG+Eub3DXF0eD/BamyHObsW4cg9
         8s+fRAP0kC2UBun4wxXiiL3L6piojfjaS/HIkFUT1Z63pGeaImfsUcRcM1Es5qrnHGfa
         ZF6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797606367; x=1798211167; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gq2BTtL8GD6us8iX0hiB8SFayTWSkEoF3G+iDN5sp7E=;
        b=O878J8/xPjZjOTD5ijqi8L/7nZtYW4fpn5Rj2j5JeEgnL2UtenAAMqFS7qQXTpKayq
         arez+2EatbxNfsd5IcvQb4bDbpx0saOfLT7LEhXoZcgwZ4l0k8tnnsbTh1HiwDmbJxXE
         A2Cs96rW4/S11JUGmTofAcUIVQNL4cCOgm2EMiYC80QuWM+LGm09YdAjWbeu+y23u/iz
         d45TcaPF68x3Mj6fuxzVFnekCTa2vNAWAfPP5v7WU2+sNRMlbcSDwoxkL+KjlViwKK/Y
         8I1DkTDlB549VQ1RYnelSyT5ScbDyeMh4H9G7IetvPew/vLCNBPYaJgE1VPIk3+VFlJ9
         +fOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606367; x=1798211167;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gq2BTtL8GD6us8iX0hiB8SFayTWSkEoF3G+iDN5sp7E=;
        b=RUYmZLdgx2LV4nPVI8BngngwY50YngdDELW9tvtK6VlHA5Q6a98J4A8U51kSlq8WxN
         I7JCEolL0hvJfrlNlvl+ijyR+QoVo1NbI7qGJVQS+6h1j6S67zLchC0kUibOBsLaJ+xj
         liWYdbzXl9BdiJLnZQvKBgjYPZj+8GiZOaPX5Gxc+DmwQ9G1jQSSvDc+vRRRMTm1J2wO
         WIUvl0dkgWwyl+LHk6jRE0z2oHo5Ud9mqLW8+0oUoCi2PVX5Zt/rEvhaRc2UfxhjVUiT
         cC007pPX2gGtNLCWpf//Qxs5Ol5Er6ML4EUK2xs//WivMNYZQA1gNZJX4hN6Ej3z/6eZ
         Njfg==
X-Gm-Message-State: AB4q+uG7jWOJj1P8Aks5w30zredZQkLzNkeD6pVdG4tlAow9c1QumDE1
	s9VC3A9j80JR+Z1hSLw2EDiTYnOGzTUuUJYvaWyeFqh38n6qXLhP92EO3p1loDTLJGGxOW5BIUM
	vHBWGmhm5xWTKuMDgA7YRbU3DIUoDD+TGi+o0A2Yj
X-Gm-Gg: AZFdTZdOt5zTDCul+gTfOj6+HarFQXtxc8YQLraIvrFce7IfVGFs7NfwYzIWRcHRE+r
	95yV5nCM2hC4dMkkTMGN4Utj9w724bMbLbxOO39Fxh6ToKbyMpl5lhleYU0Q6bl41B1NUhOf0AD
	OTLDF4eyhH+aIhwjp3ZcUSVA5KJ45pGYP2DCB3racm1q4q26IzUbDsRMMCIy2Sl2aDalTP6pV33
	OUrX5DL29lwZG04hJRYW5pqS1Cvo2zce/6dELVBlcVw0+mSq4YnRH4niYLE7HjFChdotkZbAr1r
	gqE1Lkuf+wkw6UpqlLcHpNjGGEFShdIzC4aHUGGAvVlLDc/wUgubH8XdRGzCCqQvak7wn3cYIpV
	/Tow9VzYJyQ6I4Bgke3tIIuMGqJFD672jSIQzCdhvhDRA/psccNl+7raI0av772xVksRdizyL7Q
	bagsxHGZjmkpY=
X-Received: by 2002:a05:6214:1c44:b0:923:e6e0:dbf9 with SMTP id
 6a1803df08f44-924532cf18amr110273886d6.7.1797606366454; Fri, 18 Dec 2026
 07:06:06 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 07:06:05 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <DNN90HLXOUJU.1EI44Y736A3EH@google.com>
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com>
 <DNI6212UBFNK.1BMAD5VGSF2GP@google.com> <CAEvNRgGmgcn7FLbMQ++eCr7YJvWLMGNTVuPLuPD2ZyMu8K=KyA@mail.gmail.com>
 <DNN90HLXOUJU.1EI44Y736A3EH@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:06:05 -0800
X-Gm-Features: Aa3M54q4bkkdhvaGXxuY15AF7S7Zhqy1ZzwY9A2qJTxQbJ1vl0oSQde8AcUPx7A
Message-ID: <CAEvNRgH4FcHb8sj5_or3mSQencf0vmZ_6Y7yhdUCavnDSPfLhg@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] selftests: harness: Provide global metadata
 pointer to allow clean teardown from selftest libraries
To: David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@amacapital.net>, Will Drewry <wad@chromium.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>, 
	Davidlohr Bueso <dave@stgolabs.net>, =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, 
	Alex Williamson <alex@shazbot.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, linux-nfs@vger.kernel.org, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Content-Type: text/plain; charset="UTF-8"

"David Matlack" <dmatlack@google.com> writes:

> On Fri Dec 11, 2026 at 2:26 PM PST, Ackerley Tng wrote:
>> "David Matlack" <dmatlack@google.com> writes:
>>
>>> On Wed Dec 9, 2026 at 8:38 AM PST, Ackerley Tng via B4 Relay wrote:
>>>> Hi,
>>>>
>>>> In an earlier RFC [1], I proposed having the kselftest harness expose a
>>>> global pointer to the current test's _metadata so KVM selftests could run
>>>> fixture teardown when an assertion fails inside shared library code.
>>>>
>>>> In that discussion, Kees welcomed tracking _metadata globally to avoid
>>>> having to pass it down into deep helper functions [2].
>>>>
>>>> Since the kselftest harness runs each test sequentially in its own forked
>>>> process, there is at most one active _metadata per process. Tracking it in
>>>> a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), and
>>>> SKIP() to work from any helper function or thread without needing _metadata
>>>> in scope.
>>>>
>>>> To allow clean fixture teardown on early exits from anywhere, this series
>>>> also adds test_harness_exit() in kselftest.h, backed by a weak hook
>>>> registered by kselftest_harness.h while a test is running. Tests that do
>>>> not use the harness leave the hook unset and fall back directly to exit().
>>>> Because forked children should not tear down the parent test's fixture, the
>>>> harness also records the owning PID after fixture setup completes.
>>>
>>> Could you clarify the motivating use-case for test_harness_exit()?
>>>
>>> Since each TEST_F() runs in its own forked child process:
>>>
>>>  - Process-local resources (memory, mmaps, fds, including KVM VMs and
>>>    VFIO devices) are already cleaned up by the kernel on exit().
>>>
>>>  - For host-wide / persistent state that survives child exit (like
>>>    temporary files, netns/daemons, sysfs state, etc.),
>>>    FIXTURE_TEARDOWN_PARENT() exists and handles exit(), signals, and
>>>    timeouts.
>
> Correction: I was wrong about timeouts. On timeout the harness SIGKILLs
> the test's whole process group, which includes the process that runs
> FIXTURE_TEARDOWN_PARENT(), so the parent teardown never runs.

Skipping FIXTURE_TEARDOWN_PARENT() on timeout sounds like a bug to me.

> It is also
> skipped if FIXTURE_SETUP() fails partway through (no_teardown is only
> cleared once setup completes).
>

Is the protocol that FIXTURE_SETUP() should try to cleanup after itself?

>>
>> TIL about FIXTURE_TEARDOWN_PARENT!
>>
>> The motivation for this entire series was [1]. The test injects memory
>> failures to test the memory failure path, and we need to teardown so
>> that the test host doesn't keep thinking that there's a memory failure.
>>
>> For that test,
>>
>>   * FIXTURE_SETUP creates KVM and guest_memfd
>>   * Test injects memory failure
>>   * FIXTURE_TEARDOWN cleans up KVM and guest_memfd and removes injected
>>     memory failure
>>
>> FIXTURE_TEARDOWN_PARENT() would work, mostly, for [1].
>
> I think FIXTURE_TEARDOWN_PARENT() is actually a better fit for [1] than
> in-child teardown. With FIXTURE_TEARDOWN_PARENT(), self is MAP_SHARED,
> so the child can record poisoned_pfn and the parent can unpoison it
> after the child has exited (and the VM and guest_memfd are already
> gone). It also handles the child getting killed unexpectedly, e.g.
> SIGBUS, which test_harness_exit() can't help with and seems like a
> real possibility for a memory failure test.
>

Makes sense, I agree with you.

>> Perhaps the second half of this series should have a different focus
>> then. At least for now FIXTURE_TEARDOWN and FIXTURE_TEARDOWN_PARENT are
>> mutually exclusive, so we have to compensate FIXTURE_TEARDOWN_PARENT by
>> manually closing those at the end of every test in the child, or just
>> always rely on process exit to clean it up for us.
>>
>> What do you think of always calling FIXTURE_TEARDOWN in the child and
>> then FIXTURE_TEARDOWN_PARENT in the parent (both instead of mutually
>> exclusive)?
>
> Relying on process exit seems fine to me. The close() and kvm_vm_free()
> in that teardown are not necessary since the kernel does that when the
> child exits.
>

This feels a little dirty to me :P.

I think if people were running the test within some kind of
valgrind-like memory checker we would have false failures, though you
could say the test failure itself is the root cause.

Also see [NFSD_TESTS] below where the cleanup can't be done in the
parent.

I personally don't have either use case so I'm okay to just focus on
making _metadata global if others don't have an opinion.

> So running both teardowns doesn't seem necessary right now. But what
> about making FIXTURE_TEARDOWN_PARENT() run unconditionally, i.e.  also
> on FIXTURE_SETUP() failure and on timeout? Then the rule would be
> simple: host-wide state gets cleaned up in FIXTURE_TEARDOWN_PARENT(),
> and it always runs, no matter how the child died. The parent is
> single-threaded and the child is dead by then, so there are no threading
> hazards, and library asserts can keep calling exit().
>

Calling FIXTURE_TEARDOWN_PARENT() on timeout makes sense.

> Since self starts out zeroed, parent teardown can check how far setup
> got (e.g. if (self->poisoned_pfn)). Existing FIXTURE_TEARDOWN_PARENT()
> users (landlock, exec, mm) would need to be audited for assumptions that
> setup completed though.

Yes, and yes it's kind of a change in SETUP/TEARDOWN protocol so we'd
need to audit existing users.

> And for timeouts the harness would need to kill
> only the grandchild's process group and then let the middle process run
> the teardown (probably with its own timeout).
>
>>
>> We can't always do FIXTURE_SETUP in the parent since stuff like KVM
>> tests would break, the kvm created in the parent can't be used from the
>> child.
>>

[NFSD_TESTS]
>> nfsd tests starts some listeners in FIXTURE_SETUP, which won't be
>> terminated on test failure. Chuck requested a cleanup on Jeff's patch in
>> [2]. We would want some kind of cleanup from the child (which started
>> the listener) on test failure. Or we could have a new
>> FIXTURE_SETUP_PARENT that starts the listener and
>> FIXTURE_TEARDOWN_PARENT has access to that fd to stop the listener?
>>
>> Let me know if you still see value in patches 0-3 independently of the
>> later 5 patches. Thanks!
>
> I don't have a strong opinion on making _metadata global.
>
>>
>> [1] https://lore.kernel.org/all/20260602-memory-failure-mf-delayed-fix-v4-6-a5bc7db5a9b2@google.com/
>> [2] https://lore.kernel.org/all/59d69859-6a41-40e6-957c-23159313956f@app.fastmail.com/
