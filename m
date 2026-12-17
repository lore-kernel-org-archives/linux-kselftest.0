Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535104;
	b=DY7Y+0Qp3b+eGJQNlqrbv2XSOjSGnq7902OvHXJtgtDYI6HAnARoQb/+YHJXf5SjvTzZ
	 G3UIntwmr9UC97HrHCoiwuqpGhYhpBa+cWLB2OhLFuOfel/G/EBZaYnoInlpgvpHbYsPN
	 pc5wDJChpdwWQNuUPblw2UO7P8JfDXx4bjUK/So5xEZBXmNcRmE3a8O5xTEBrwYB9bekj
	 eO/YHECrWC4ACIwvfB2ZtocjChep05dFnhGE36Y/iMlVJ1aHp6NJSlk4+Dewlvd2eRdVn
	 6eJsdOp8J9Xf+FNaMtB4vsFLu/WSeBnqxdyYiV91pvLlPb6DJnRoCnpZrM1FRrMPcUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=TZJ3U9uxDHxppIwd0TDCCVlrB3J/KEx9Lesrs4BeOhM=;
	b=ZAgFOlWWrw83uIEt8aicK4nqIMiffBC/ITC2vN7N9ThquVfENhrOHYKGsYBhhY5i3Uka
	 hbTk7xE3ZhZfP7/MBVRhQbqj9aky4+TPzv5EKaHbx9RgZpTyMnjI0KQ9Ng/4MCK6EnndA
	 G/PUmEA8La1cXs/Ja6ux3nHpbufHCX8i2vphX5ghI4g+3UH0io0cjAtDYKPBavWkvj3+w
	 J97RDUhKaUozrm4TrVEGkQmYQTWa5OglKTMkFsg2RmHyGYA9O0qZus5ZebEJ/5nHyX7sv
	 cTdFKBLHC6QQLVt2pNhRMF1ISL0OBRyTwwghHiITsskMl4xks4F5bxo4RpPgMsV0zOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="D+3JXxm/";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB384606A685
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB384606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+3JXxm/
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f53ed6a424so7536305ad.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 11:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535103; x=1798139903; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TZJ3U9uxDHxppIwd0TDCCVlrB3J/KEx9Lesrs4BeOhM=;
        b=D+3JXxm/HDOKzCoBFyT9FE3deqi0gK63x6t0YjYBJnA6PRLiT53KsUBJpArK1JJPw9
         HSCTaQGDJ0JoUoGkd8ZHgEx7YBfk2LfPXBBueS8fDXCV2s7RNqNvo+4TSEWvKzTLteOD
         ple7HH5VXKAabQOclZeu5IxYWCV6hEUYvicQ78WlFnuxy0Rb95fWv3PeVCCoi0sAT9cG
         0cr5E8ROaqOwQvl5XcyO41jCvThpcQbp/oUaeoaO2qjjhD9ucH1f42J9Iqzu36Uckib0
         ZCszpCnbGAYHkJrJSnEfBJXIITSIviQKNhNlqWyRwNzFOqZJQyaBzFrfG7MOi0X+p/DR
         diHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535103; x=1798139903;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TZJ3U9uxDHxppIwd0TDCCVlrB3J/KEx9Lesrs4BeOhM=;
        b=w/6asP80w5MzOd1reQyyJPKRtVDUI5iwBNtN8UHg6ISlpQYn9S7bgAiZEhz11j7LyR
         n5+CymIjzpOrkQup1jrIdiFnjIUHCu5BL9r4reB03TDLyJ2DeQndR2xOPnPIjlM7Shxt
         9IiWqZ+qRJYolERbdsdt5e01/F787rZFNGZpx4VbobVG/UFVd0PQnccSUTtsX5RW96GM
         zVvJ7cr2ywFAO4ZM21VTYyr0gOC33w3ATKjJU+2HB/z3a8UiLlw37weIEcvC28pDZr9G
         jbKaJcRaIDLnGsCnGskl1zS7ntgACZnBRMBmvYNwHm5DbeGairCmePWORB8mbmKBqJPv
         rNqA==
X-Gm-Message-State: AB4q+uEeTm9uWiFa+pVzclsVa6wFuKHun87M7M5QCg7tEmSYnx6T8GwH
	XMg1ofd/Llvo1dPNMQ5vOs+6Jk82MjbAwgTcn4jx+J94Gh/aYd1g8KxKb/RMFUK31A==
X-Gm-Gg: AZFdTZcL6SFBghgO5Xbd/nvXYZaQLZnPqxhP9G4yzlshP7oCfGFR9vJOSoj686nzjTC
	2wBveZ3WAf6tkGIt+6hG/fT14lK+HlVa53vexZya5pOrc+2IDqui/U2mlzdjB9gFnsohdJRyhRl
	5zTP2oIAu/TRcVN9cTCgjZ7UwfxnxwqgA6g+QZQUoqktunXpMtahL20sEdCzI8UHLc89W7/8vXo
	DBQP5ZEV7zgMVvknvUB/zrFeNpyOdKVEmG922auBhMwEv0GJ7Fn7sgy3c7sV4g5VL78mO/btOkq
	y4GGk7pe5oBwPKffJ8eOr06QIg7K0qjcOO8lqV+e8+2J+00LdXQ3U7G2rsLOd7cFwFyEH9H82rt
	F6m5KWpiYSM9W+qprx6V7UcWR9VmOmqT5R32RF/gFAnIVd10IXHY7+Niq0maaluM/qZ2nMoFwr+
	WlycXtwRviBjR+0APMTcRzJb94x1T0FnrNNFzkgwG6LVlW2XgCRF3JqMqMbRpfG1JB/L1OalkcP
	bhm7IW29mq6xxa0QebppVQMPpf4sBT2ejoKkGWjuKcTCjZwyIRnOxXYU4QWUQh2zVXnDgN8oBH3
	RuwirT6sU9z15emlXT9NIoGuw+gCOctO7a+C54j/8G6lM7Dj3ncBtVnIT79rnDjkJrNUzzRjyTu
	3RlzXjrRPPA==
X-Received: by 2002:a17:903:160c:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f548b4e0c1mr23973075ad.23.1797535102652;
        Thu, 17 Dec 2026 11:18:22 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm82532105ad.13.2026.12.17.11.18.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:18:21 -0800 (PST)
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
Date: Thu, 17 Dec 2026 11:18:21 -0800
Message-Id: <DNN90HLXOUJU.1EI44Y736A3EH@google.com>
Cc: <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-nfs@vger.kernel.org>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <thomas.weissschuh@linutronix.de>, =?utf-8?q?Thomas_Wei=C3=9Fschuh?=
 <linux@weissschuh.net>
Subject: Re: [PATCH v2 0/9] selftests: harness: Provide global metadata
 pointer to allow clean teardown from selftest libraries
From: "David Matlack" <dmatlack@google.com>
To: "Ackerley Tng" <ackerleytng@google.com>, "David Matlack"
 <dmatlack@google.com>, "Shuah Khan" <shuah@kernel.org>, "Kees Cook"
 <kees@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>, "Will Drewry"
 <wad@chromium.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar"
 <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Darren Hart"
 <dvhart@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Sean Christopherson" <seanjc@google.com>, "Alex
 Williamson" <alex@shazbot.org>, "Kuniyuki Iwashima" <kuniyu@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton"
 <jlayton@kernel.org>, "NeilBrown" <neil@brown.name>, "Olga Kornievskaia"
 <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey"
 <tom@talpey.com>
X-Mailer: aerc 0.21.0
References: <20261209-selftest-teardown-from-anywhere-v2-0-fa01689bdf1a@google.com> <DNI6212UBFNK.1BMAD5VGSF2GP@google.com> <CAEvNRgGmgcn7FLbMQ++eCr7YJvWLMGNTVuPLuPD2ZyMu8K=KyA@mail.gmail.com>
In-Reply-To: <CAEvNRgGmgcn7FLbMQ++eCr7YJvWLMGNTVuPLuPD2ZyMu8K=KyA@mail.gmail.com>

On Fri Dec 11, 2026 at 2:26 PM PST, Ackerley Tng wrote:
> "David Matlack" <dmatlack@google.com> writes:
>
>> On Wed Dec 9, 2026 at 8:38 AM PST, Ackerley Tng via B4 Relay wrote:
>>> Hi,
>>>
>>> In an earlier RFC [1], I proposed having the kselftest harness expose a
>>> global pointer to the current test's _metadata so KVM selftests could r=
un
>>> fixture teardown when an assertion fails inside shared library code.
>>>
>>> In that discussion, Kees welcomed tracking _metadata globally to avoid
>>> having to pass it down into deep helper functions [2].
>>>
>>> Since the kselftest harness runs each test sequentially in its own fork=
ed
>>> process, there is at most one active _metadata per process. Tracking it=
 in
>>> a weak process-global pointer allows ASSERT_*(), EXPECT_*(), TH_LOG(), =
and
>>> SKIP() to work from any helper function or thread without needing _meta=
data
>>> in scope.
>>>
>>> To allow clean fixture teardown on early exits from anywhere, this seri=
es
>>> also adds test_harness_exit() in kselftest.h, backed by a weak hook
>>> registered by kselftest_harness.h while a test is running. Tests that d=
o
>>> not use the harness leave the hook unset and fall back directly to exit=
().
>>> Because forked children should not tear down the parent test's fixture,=
 the
>>> harness also records the owning PID after fixture setup completes.
>>
>> Could you clarify the motivating use-case for test_harness_exit()?
>>
>> Since each TEST_F() runs in its own forked child process:
>>
>>  - Process-local resources (memory, mmaps, fds, including KVM VMs and
>>    VFIO devices) are already cleaned up by the kernel on exit().
>>
>>  - For host-wide / persistent state that survives child exit (like
>>    temporary files, netns/daemons, sysfs state, etc.),
>>    FIXTURE_TEARDOWN_PARENT() exists and handles exit(), signals, and
>>    timeouts.

Correction: I was wrong about timeouts. On timeout the harness SIGKILLs
the test's whole process group, which includes the process that runs
FIXTURE_TEARDOWN_PARENT(), so the parent teardown never runs. It is also
skipped if FIXTURE_SETUP() fails partway through (no_teardown is only
cleared once setup completes).

>
> TIL about FIXTURE_TEARDOWN_PARENT!
>
> The motivation for this entire series was [1]. The test injects memory
> failures to test the memory failure path, and we need to teardown so
> that the test host doesn't keep thinking that there's a memory failure.
>
> For that test,
>
>   * FIXTURE_SETUP creates KVM and guest_memfd
>   * Test injects memory failure
>   * FIXTURE_TEARDOWN cleans up KVM and guest_memfd and removes injected
>     memory failure
>
> FIXTURE_TEARDOWN_PARENT() would work, mostly, for [1].

I think FIXTURE_TEARDOWN_PARENT() is actually a better fit for [1] than
in-child teardown. With FIXTURE_TEARDOWN_PARENT(), self is MAP_SHARED,
so the child can record poisoned_pfn and the parent can unpoison it
after the child has exited (and the VM and guest_memfd are already
gone). It also handles the child getting killed unexpectedly, e.g.
SIGBUS, which test_harness_exit() can't help with and seems like a
real possibility for a memory failure test.

> Perhaps the second half of this series should have a different focus
> then. At least for now FIXTURE_TEARDOWN and FIXTURE_TEARDOWN_PARENT are
> mutually exclusive, so we have to compensate FIXTURE_TEARDOWN_PARENT by
> manually closing those at the end of every test in the child, or just
> always rely on process exit to clean it up for us.
>
> What do you think of always calling FIXTURE_TEARDOWN in the child and
> then FIXTURE_TEARDOWN_PARENT in the parent (both instead of mutually
> exclusive)?

Relying on process exit seems fine to me. The close() and kvm_vm_free()
in that teardown are not necessary since the kernel does that when the
child exits.

So running both teardowns doesn't seem necessary right now. But what
about making FIXTURE_TEARDOWN_PARENT() run unconditionally, i.e.  also
on FIXTURE_SETUP() failure and on timeout? Then the rule would be
simple: host-wide state gets cleaned up in FIXTURE_TEARDOWN_PARENT(),
and it always runs, no matter how the child died. The parent is
single-threaded and the child is dead by then, so there are no threading
hazards, and library asserts can keep calling exit().

Since self starts out zeroed, parent teardown can check how far setup
got (e.g. if (self->poisoned_pfn)). Existing FIXTURE_TEARDOWN_PARENT()
users (landlock, exec, mm) would need to be audited for assumptions that
setup completed though. And for timeouts the harness would need to kill
only the grandchild's process group and then let the middle process run
the teardown (probably with its own timeout).

>
> We can't always do FIXTURE_SETUP in the parent since stuff like KVM
> tests would break, the kvm created in the parent can't be used from the
> child.
>
> nfsd tests starts some listeners in FIXTURE_SETUP, which won't be
> terminated on test failure. Chuck requested a cleanup on Jeff's patch in
> [2]. We would want some kind of cleanup from the child (which started
> the listener) on test failure. Or we could have a new
> FIXTURE_SETUP_PARENT that starts the listener and
> FIXTURE_TEARDOWN_PARENT has access to that fd to stop the listener?
>
> Let me know if you still see value in patches 0-3 independently of the
> later 5 patches. Thanks!

I don't have a strong opinion on making _metadata global.

>
> [1] https://lore.kernel.org/all/20260602-memory-failure-mf-delayed-fix-v4=
-6-a5bc7db5a9b2@google.com/
> [2] https://lore.kernel.org/all/59d69859-6a41-40e6-957c-23159313956f@app.=
fastmail.com/
