Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840633;
	b=wPWZkkkwbOU8WfyGQWNQBMqo4fX3XkIJkVIlhkBPOwvcodIB1gOeq7RsoabtWnsQIGG+
	 uggiaLb7LuxN2RoJG/fWfVnSk4vBzEc4YoFKZJNhmhrUzOMezElviLhf+U/PoD44ttDsN
	 z2Ws9L8WUKzfvR8DzbCuwfAduuZF6rwIQF4IYfpVutvobIB8YeKsIeH8sepQ+WdcnHz3/
	 rZ7rY8HZDvkbxRmWD1fXcjGJ4lC13RWLhgTN71hX/ZTMbvaIGnMv7FomndQ+mUbs794x8
	 uy4hxuxEst5PzQ27H1GhroIpKVIcE2XhxxmaVkba2Z9MdLgPh4ZHDvDCzH6BrWNLcCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LO5Q2Fxgy8jF8Ffh58i9HJcP5Del3uY8MKhSrpWKNtg=;
	b=x5Bp1GyoEF4dA8KdWQDqyIQ/HLf4XZ90arLKopjSfcjvuIJwrd/oSv3yD4OaJbRPdfZ0
	 7SLhv7gf7ViAryA9/uzI0RdEMU+ivJ3Wo0Rx6GEo6J1N6uojTZBk9DI78ydMfXEXFJ4ju
	 tiD3z34GIgk7Zi1bkU5wKOpyNbnywHTIpftO0OzJhhdew35Z5NEsOC8SZzEcaJGjOv5Mu
	 AtbTF6kWo/YGhiBbHN3kkIyDnOyC1KcnmWa7+57OmaCT08sZT5qxx8CJPMMXCWH55THMB
	 T4kRAUC9QstWdp+MGgHZUbLoQD4wI74plwfPpsHVOagKqQ1zQlahmzKK0o0sx82SMRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sr1riWdi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE0F606A31A
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 08:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sr1riWdi
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b8f515db4bso8016087b3.3
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 00:10:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797840632; cv=none;
        d=google.com; s=arc-20260327;
        b=JSlOscuV11u4RPNVM1u/kVw0WeD2WpxZ62pA+N7qB+h+EOKKd6UQ+UvLuDpJnMj+ha
         LwVDfDCtm+onI1IPZYLL8TqrOJonwR0ShvlWLsFlYEEygYqMF9FZ/iaPlgnCMOPdrBHA
         Sze1Sj3rPswTaNRqQPltxFBaJhHqo5H0jKDzM69IDbzYzoLBFiU7mSSKjNkcFlsdXPgK
         OVyPwemx5N2bf+dLoE3UjU19x0Tj2JaHWxBDCcjFHPjODDuYmdzgseXNNdaSjDI9QM1u
         8IVDWjKvze2fCUaA9UygtEhtkx3lTywyBgeTtCxJlA96qFLwOAMqZpw1i6aaF79wRWyn
         vnYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LO5Q2Fxgy8jF8Ffh58i9HJcP5Del3uY8MKhSrpWKNtg=;
        fh=Yh0PKBIcLf90+ibef3QgIT0whtHEV1hfKApS3YKbsmM=;
        b=XOY2kXRJGWiSSvBctHqcXE2OTIEbjT3kTitLiDS1/vnJFZTjICQloxZDc6vBKTJFRr
         /73BY4eB+7wzmaxrfIdKkH0x+a2wbwLtrOoqH0NY7eNX17BoQfCknKE4m1ZppcSCkoKg
         j03beRkeRIGwdP3nD4CAyErFiOExTEnMr/lIohVttNKHDabJvGm7hY4ogk+x61O5CU7F
         AcXkTZCjsuZtejSvu1x1pWqqILY0CeR8BILSHx+RofILff/3W4s31saF23ehSY3wTJ4c
         1LDxyo7i2fqEXkaDqUJVAbBG1z3+jePCJ2ogaETs953NNoc/cJAXWIqNdXjZPxMjKo63
         tj0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797840632; x=1798445432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LO5Q2Fxgy8jF8Ffh58i9HJcP5Del3uY8MKhSrpWKNtg=;
        b=sr1riWdizldAoDLFaruX+tbDoWf2DQ6YjW9JHkP80yB3rQjMGT3uh8J0AQclLuUik2
         EhiQmq4O1lZJzp2SKjxxrbE7+Ag8RrSpf64Px0DqCwmDebaPdN6vZYvFkGzrZqAZgW4b
         rsahuz9XtJ22gRNdXnAIEH0FoaeXuqgwhXRUvxU6iSJYpQiBHw+kUQY1e0OOdqrlfOpX
         ABicyiOPWwEOf3paoEOO2jS4sgKXnuO7GF4ZbvXtWUAiqOdeZMoB8Hhnx8/Z/1xlA5iq
         OuCOXX2hysVr/QMatRa2CSrAhzIsGEnaxHbvYMaHPPv7ie0CvwdK6hrrPlCatG2OGVUT
         K0Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840632; x=1798445432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LO5Q2Fxgy8jF8Ffh58i9HJcP5Del3uY8MKhSrpWKNtg=;
        b=HcPyzSrUcWqOFyRDOPhuxz7PE+0hWSHWATfspOx1Ax7jmUwIzM5nuMCPgSZKpuZNCY
         pvzSLVkFOdO18E7Kz7F8LT6DOEzqm979AXlGDpsRjasaMx6cHUzraW6foc1Qs/0kLTfz
         mpf+wbEMgQLiI4EtirqexxFOsYRqMdaI90wumO1NkjZ5wc4JmKDrr37SuJ9sIglAoLl3
         oK572KeiOB+XHe+ceI8Ny7syQ54Pd/TCWJSTelrLxDyMNZIongswoe7jTJzb9WNmbLyJ
         Mk0EEHUvcawpBLtY9uJ+Oy0sln1VWpIELkeVJuQEhWrJrL19gGZVIgnMWV5PHg9wTVwg
         YnuQ==
X-Forwarded-Encrypted: i=1; AL+hErFVEYVZ1Y9RXgHJ0Y4M70vPZH1kPTFtHvoaby1qTLKpvaBysv9Qk0e5JoizNomaymlT1AT/9EWTPTJFJT/PRFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmX5GYrX3QQUqiLa6lDuPN0SvG4b8NogSFry8QuaFGkZdKv+y6
	I++/oHHngoOeAwFcQU+502LP2YujYbkCb4vz9BkIir1Zn9Lne31/E48HHWTqsyiZdzqAfojEyWj
	sqRPnoMZUvaxJ7TL/OgNBRnksKSWJtFI=
X-Gm-Gg: AZFdTZc2iLjALp/psw9dzEyafmkOFnntelYSKB3msLdIyGonaCLAr5NRgJuYbJMdzyH
	rMoHd/FEHlPjVff1XfU/+c5bmV1LCmO9QPm0waRTIAC4yp5//Rk4Dq5cbyh9Ji6k/Z93zhVcQVI
	A1oIOvfnbltE3wF3s5R05DxYnMdeeTVilMiIV9Ty0k1Uxo0CASjbr10wJ8Cp+Avv23iU3kEbilM
	ivQsZ2gp37cJbhxSv9WINASlZWUtpeEZ1gQDaV+oNiADURScZvrI3Hb2eaGyGp+r5d1392VCioG
	KljQSzhWlUiuME5UT2d/rsfcNJTzUKQSDSMJ5ifOfn0XhfPElk+qW8FVDsOYjhYKn8JQIPyNkMc
	b9yD3Hsm4d4tfSwfrlK1ELzA4Cl12kWuiP67oz8+8VKZ9ANdxiSFGPvvMhxbxeWFw+DDdaxHAaQ
	X25WoEwQ==
X-Received: by 2002:a05:690c:e20e:10b0:8b9:48a:c1e3 with SMTP id
 00721157ae682-8b9048ac511mr2606457b3.25.1797840632388; Mon, 21 Dec 2026
 00:10:32 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179782863722.34224.13529767765107963232@gmail.com> <ayi8r496HaRYyYbG@fedora>
In-Reply-To: <ayi8r496HaRYyYbG@fedora>
From: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Date: Mon, 21 Dec 2026 16:10:15 +0800
X-Gm-Features: Aa3M54qI3KEM8EmWh9DTdJ7g9JiRgKuI0DGd7R28EcvdOVa7xShYlODd1qzw3eo
Message-ID: <CAOhL8pZf94s8QL_5CZKWSZTGPYJCiqce9B5eM+2dpu5cQ2rNQw@mail.gmail.com>
Subject: Re: [PATCH] selftests/run_kselftest.sh: Report failures for missing collections
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	Brendan Jackman <brendan.jackman@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hangbin,

Thanks for the review.

> Why are you removing the test directly? Are you trying to simulate a
> scenario where the test directory gets removed? I'm not sure why this
> is happening. A test install failure should abort the installation proces=
s.

Moving the directory was only a minimal way to reproduce a failed cd.
I also reproduced it without removing any files or changing
kselftest-list.txt:

In a temporary installation, I ran `./run_kselftest.sh -c size` as an
unprivileged user. With the root-owned `size` directory at mode 0755,
`get_size` passed. At mode 0700, `cd` printed a permission error on
stderr, yet the runner still printed a plan of 1..1, reported zero
failures and exited with status 0 (observed with both dash and bash).

Also, runner.sh already reports a warning and a KTAP failure when an
individual test file is missing, whereas run_kselftest.sh silently
skips an entire collection when `cd "$collection"` fails.

> I think this issue exists before this commit, no?

You're right. I re-tested the earlier revisions with a single
unavailable collection: the parent of d9e6269e3303 exited with status
1, while d9e6269e3303 ("selftests/run_kselftest.sh: exit with error if
tests fail") exited with status 0. Commit 2964f6b816c2 later added the
global KTAP plan, making the missing results more visible.

I'll update the Fixes tag in v2 to point to d9e6269e3303.

> Reporting only that the test failed does not provide the reason.
> A report stating that the collection directory is missing would be more
> accurate.

Agreed. In v2 I'll add a KTAP diagnostic explaining why the collection
could not be entered (distinguishing a missing directory from an
inaccessible one), while keeping one failure result per selected test,
and I'll document the permissions reproducer in the commit message.

Thanks,
Taiqi


On Mon, Dec 21, 2026 at 1:44=E2=80=AFPM Hangbin Liu <hangbin.liu@linux.dev>=
 wrote:
>
> Hi Taiqi,
> On Mon, Dec 21, 2026 at 12:50:37PM +0800, Taiqi Ding wrote:
> > The KTAP plan counts every selected test in kselftest-list.txt. If the
> > runner cannot enter a collection directory, it skips run_many() without
> > reporting any results for that collection. The failure count stays at
> > zero, so a job can succeed without running a single test.
> >
> > For example, in a temporary kselftest installation, move the
> > kselftest_harness directory aside and run:
>
> Why are you removing the test directly? Are you trying to simulate a
> scenario where the test directory gets removed? I=E2=80=99m not sure why =
this
> is happening. A test install failure should abort the installation proces=
s.
>
> >
> >   ./run_kselftest.sh -c kselftest_harness
> >
> > The runner prints a plan of 1..1, reports zero passes and zero failures
> > and exits with status 0.
> >
> > Report a failure for each selected test in the inaccessible collection
> > and continue with the next one. This keeps the results in sync with the
> > plan and lets the usual exit status handling honor --no-error-on-fail.
> >
> > Tested with dash and bash using installed kselftest_harness and size
> > tests, including partial installations, filtering and dry runs.
> >
> > OpenAI Codex helped find and reproduce this runner bug, write the fix
> > and changelog, and test it in response to a request to check selftest
> > coverage and report a reproducible failure.
> >
> > Fixes: 2964f6b816c2 ("selftests: Use ktap helpers for runner.sh")
>
> I think this issue exists before this commit, no?
>
> > Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
> > ---
> >  tools/testing/selftests/run_kselftest.sh | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/tools/testing/selftests/run_kselftest.sh b/tools/testing/s=
elftests/run_kselftest.sh
> > index e11b0e93b..c5ec09d05 100755
> > --- a/tools/testing/selftests/run_kselftest.sh
> > +++ b/tools/testing/selftests/run_kselftest.sh
> > @@ -151,7 +151,13 @@ ktap_set_plan "$total"
> >  for collection in $collections ; do
> >       [ -w /dev/kmsg ] && echo "kselftest: Running tests in $collection=
" >> /dev/kmsg
> >       tests=3D$(echo "$available" | grep "^$collection:" | cut -d: -f2)
> > -     $dryrun cd "$collection" && $dryrun run_many $tests
> > +     if ! $dryrun cd "$collection" ; then
> > +             for test in $tests ; do
> > +                     ktap_test_fail "selftests: $collection: $test"
> > +             done
>
> Reporting only that the test failed does not provide the reason.
> A report stating that the collection directory is missing would be more
> accurate.
>
> Thanks
> Hangbin
> > +             continue
> > +     fi
> > +     $dryrun run_many $tests
> >       $dryrun cd "$curdir"
> >  done
> >
> >
> > base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> > --
> > 2.47.3
> >
