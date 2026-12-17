Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521701;
	b=aJdXjoUG2QTyNnkeb9Sdlk5b1KVpo3UJZ7ZVFmZq/LY2H0/Q6WKoZqCff7Imq+wdajjl
	 d/fIqx0nes8jMqds0+mtE78kA034YUm9bsezaQxo8URkqwv4mBCwxLohi/T4/AN/hv+52
	 eZpwPduwyI0zojHPNXS8Yv4ShR5HJmZuyWNiTo2YElhfbhaVhrDUiMPyHR9k7DM2H92eu
	 debIHOSdLVxUPdMNow6Mx5+9svTrWiW/9o/ycP+nRMyfXvS+/BMt9mMd+L6wtrXQeV1lp
	 BbrV84gpZ3/RhipnTwYo/WO+2f1kUrbkYzgCSRZegacPw9ZuNC0J3boxQz++iSOWJIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
	b=SiufO8wSOI7W19bA3G9jR0BEkTr158qOUwh3ge7Su47HgZCzAW4tvUdtYHcgNa0SdkIe
	 XMKKx5iyAap6O8zOHqOvXBtar7dPW+MqfuPG8UoCrY73sGqd2bXAvtmqcq2YPzjlMxDiB
	 SH7aHWcKEM+7m76WMC4bFwJ8jvDlFydzjiulLLvivcYKMI3kst5K8P/eNnsXvQUCoy8Qd
	 Xopp7nw71jZ9xC4lShjfa6p0L+/i1yItnm6Dykmgb+eoWVfVkmKjZLlaonQoOGg7y3C6/
	 aeOxkwpjZncT47FF2WyArE21XoboWxPyf6I0VmGSjmmAFDJPCrUw7zHScT/JxLsZ5Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDP6s5gU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED37606A331
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 15:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED37606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDP6s5gU
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5cd9b3131so662425c88.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 07:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521700; cv=none;
        d=google.com; s=arc-20260327;
        b=b9F80U9bNyQ1ac6wvkZ+qTqTOqqHBlt6rBN/4AFWd0nbW3u6ADclgaJSM26Obo5Ykw
         doQhYkLR0ljZgMj3nqX6oaVGj8vYNdmetUueuB/GB5u9wHmT1dALjOHD12sWkCuB0u0l
         Qql+vfaVuLMini2nXI4YvktaKL+qA9143V1IHPohoPA5ty7ZldufKyzrHTi7fdbtKPBt
         qj9vYh2SHC7l4A262dt7Ddp/125PGMeXpnFLRYXzDIB09z4rEtKXkd2loCtj4r6hF68r
         I+cQ0c4rq2p4UiFgGLoPZhT0CCV1SQvOPZaIT3FBOg9IjnoqKDf2/5XNdFnrMrY0n8QZ
         oDzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
        fh=yA/GKOKTtJtCpotpGS9s47t7KLTbGrk/UUx+1CdhI30=;
        b=pXX5AWM9ICCbof+D9Fe3q0sOU4vXzfszsaYpk5rvz6R1B6XCThupBOgMcJSTzDudsL
         90k+kwOLsWTzFO7mAHRoF1vmoFaqXipgHp/bF8HO0JsW7m7swxvBmjJIIriYQfNnPHVu
         sLshxhRuWrvFQ5j7LE/5RrUwuix1XeyoXzniA0g4PfpKqvh6fnzNeACbpA2St5Q3NwYR
         N18K3l6Sr6WDo/p64E1B6MqZ3kH/Brr+OqY4TKH1KRpTqib1Dl6ERzxVRXZJlkJqNi6p
         OQGo/KzBXQu5OZsRFqIiUx7XGSbrUjTG+brx5kte/UrItTa8Ys7Lufhoo/d1xLceitCg
         dviA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521700; x=1798126500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
        b=CDP6s5gUGXcH9CNADfrjSKaNwlJRyrtfEM7PswelvhR7TZ6HYiAR6MLRUzozCEQMpc
         eC52kqafo29Q1w51fHj7Hqu3VxRhNwx59xAvblGlgAwHdUsFqiTTsp6GbZhwfuuW/K2a
         gc5BOCerbfxoCDlXkWCj6L0zMI5ZWLY/rJH/UA8nIToH4yJd2NVFzfZpF6v+DSjrZJqp
         qBzseDlZDh25vVesPJGonaVJHOegqR0kShuQq3cA8EhIkKoNZmv9nRg8Y/1pXxicL7R7
         hLZLLYIbXi24u1sGnuj7Aal/T7Vk8HnMuBzAQCluO8+/I9fheoxppqgNl7MoCCw0IMtL
         0Lfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521700; x=1798126500;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
        b=xdwXOrQMvTVqLsdVNjB2daNKgji2ZanyAPe8yR7R8FXqmHPWqgPlIRdNIdyrc441Kz
         gkLKEYllreGYkVnvJYUhwf5uDW9Z6ScO1Ley18KLpNnV7qw+fAgupkp/hJRgTqgpXyxh
         NJtTEzYpmUR8SVU5hAq7qItDDRxHfrzHimcYqlIgXfAhzWiclw8qvHEpNsPUWTiudocT
         ZFgkpMEDc++6uw59E2UUpKctAznI2Xt+qO5so98u4N4umVpQUOmmHkw1acVIS1WsYW/O
         tIwIlUPAmKwrvLGhXgES4sHGQhoGJnnHfB3wj2AgHBOz3LMNLokhuWQ96j0XBT6iH6U5
         C1bg==
X-Forwarded-Encrypted: i=1; AL+hErFnynl+ApqNNRAsXVnk+shoPpQEiOlvs2NX3VIIRDTT58Ph9kWHRTnizE7vgAGTqoZqGWkFCaLIwBCscanWeGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvWxOf7fA88hLKbvcAxdc26AtjrwXeRqeGa1R+DDYEETSXybuZ
	Lctxk13u4bvQFsDDLYQUsPbeifE/bM9SkD//omNquFL1Ke1LAjSbo854TwGXjAw8EEtcl+LiUzs
	WTKX9qhjKh01m6NOqBP+Z+6DZEvG0UoqcTg==
X-Gm-Gg: AZFdTZcbJr8+EZWT6sL7RVzG4Jl0fz51F9EITKAr+/F6zSGJvKSSuQPz4aVVSfahzWy
	T69zkkvZfWEax4kkgx5uySqi2wMcjkG2pNVFzhr+Zi9JcnJNfDF9xWnCTtQwabHQbV6GSCgsnDu
	AGlqJ5+Uhngxte6KzztxO2Ja5DOdD8KgW5FhbkZ6o673+N+UxGxSnvvmfsApLdwAyjpWUKH5wuG
	rhYcRuepDEK+nbGVClPe0TllhIvNxV/DQZhDUdKM6gEg7t4HEyzCIcKFUas0Dtaoy/CTgKL+jnU
	fasMhm/6RmHCP6tGENjsgPS6grcajMwq1/iRlFfXGeXxgWZ2Z9s1Yf9swjpXcqGZbpbhb3opamc
	VBFZZZuei80UK1fS33/wDm8g4eDrmoRdwJ75JuLqHfUZsdjAKgzsMY3dSi5Rg2TirfPUXiAsE8z
	ihnDU5yOZ2LkMz7ocEZrjyXcQGGmCb0QMHxzExfKZFvE7Q/BCXQVonp1wUq/as1yG0cSm06Ns=
X-Received: by 2002:a05:701b:4518:10b0:1b2:6d4d:9d8a with SMTP id
 a92af1059eb24-1bacae93399mr3490074c88.2.1797521700012; Thu, 17 Dec 2026
 07:35:00 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk> <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner> <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
 <74F753E6-1169-408F-94FF-6A3C36A6DF5F@linux.dev>
In-Reply-To: <74F753E6-1169-408F-94FF-6A3C36A6DF5F@linux.dev>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Thu, 17 Dec 2026 16:34:47 +0100
X-Gm-Features: Aa3M54rg06Jkswx75vnZ9Xt6Cf2ZzY-c3ULOwkqjpCpkJQ0jy3F9_xRIGbNoOLc
Message-ID: <CAGudoHHpO9N9UyX54sZq0B7qdreOLLm08kwHdPgonBU8x+f8zw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>, Jens Axboe <axboe@kernel.dk>, linux-api@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	oleg@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:27=E2=80=AFPM Bradley Morgan <bradley.morgan@linu=
x.dev> wrote:
>
> On 16 December 2026 14:48:41 GMT, Mateusz Guzik <mjguzik@gmail.com> wrote=
:
> >On Tue, Dec 15, 2026 at 08:18:34PM +0100, Christian Brauner wrote:
> >> On Tue, Dec 15, 2026 at 10:19:52AM +0000, Bradley Morgan wrote:
> >> > On 15 December 2026 01:49:47 GMT, Jens Axboe <axboe@kernel.dk> wrote=
:
> >> > >So yes, I do think io_uring is the right interface for this, and yo=
ur
> >> > >refactoring is certainly useful for the last few io_uring
> >optimizations.
> >> > >Not strictly needed, but they do get us further.
> >>
> >> I don't think it has to be one or the other. Multishot waitid makes a
> >> lot of sense for anything that already runs a ring.
> >>
> >> So I'm fine with having both. Both can easily sit on top of the same
> >> code and report the same thing. IOW, the claim/finish split goes in on=
ce
> >> and the system call and multishot waitid are just two ways to get at i=
t.
> >> That's how sys_waitid() and IORING_OP_WAITID work today.
> >>
> >> > Thank you, so so so sooo much for trying my series and deciding
> >io_uring
> >> > should be the home, I have one short question tho, what about rusage=
?
> >Have
> >> > you tested/accounted for that? Since it seems you've got a better
> >rig(s)
> >> > then me :)
> >>
> >> waitid_batch() always collects rusage for every child and there's no w=
ay
> >> to turn it off. Rusage needs to be opt-in in both.
> >>
> >> For the system call it can just follow the model where the array size =
is
> >> determined by userspace and we have a reasonable cap in the kernel.
> >
> >I don't know if there are real programs where this helps and I'm not
> >going to argue otherwise.
> >
> >I'm going to argue that the first order of business is removal of read
> >locking in the waitpid path and whatever further work should build on
> >top of it. Note this would also help the new machinery. Worst case,
> >whatever new code must make sure to not get in the way of removing said
> >lock acquire.
> >
> >Everyone's favourite workload of building stuff does have the following
> >characteristic: first call to waitid & co after fork finds there is
> >nothing to reap. If the call is blocking, the wakeup finds someone to
> >reap. This can happen on all CPUs in parallel leading to quite a bit of
> >contention on tasklist_lock when paired with fork and exit paths.
> >
> >The first iteration which typically does not find eligible processes
> >justifies taking tasklist_lock for reading. Even then, actual reaping
> >requires a write lock.
> >
> >While the fact that the lock is global puts a ceiling in scalability,
> >the read -> write usage pattern exacerbates the problem.
> >
> >I have not seriously looked into this in the Linux kernel and it may be
> >there is nasty stuff making it complicated.
> >
> >However, chances are decent this is solvable with a per-process (not
> >task!) sequence counter updated on every reaping, reparenting and
> >whatnot in lists the caller would look at. The fast path should be able
> >to reliably walk the list and "consider" all threads without resorting
> >to taking the tasklist_lock at all as long as the counter did not
> >change.
> >
> >This is my $0,03. I am not signing up to doing any work here.
> >
>
> I dont think this series gets in the way of that tho. Claim
> and finish are split out, so a sequence counter fast path
> would replace how claim finds children, finish stays as is.
> Batch also takes the read lock once per call instead of once
> per child, so it cuts acquisitions today rather than adding
> new ones.
>
> The empty first call still takes it, same as waitid today.
> If the counter idea works that path gets fixed for both.
>
> Is your objection to the syscall itself, or just that the
> locking work should come first?
>

I explicitly said getting rid of read locking is of known real-world
benefit and should be done first. While I question whether the
proposed mechanism is all that useful, I was not protesting it.
