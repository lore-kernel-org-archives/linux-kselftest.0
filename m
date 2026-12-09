Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796809156;
	b=p67j+e8WdDn4gUSgnV3qChh86zlwVqEOitil6JC7+zPtRXw+K5/KO2z+XXXJUoGfJesG
	 Yp8AQuvbjhtUxLgwPv2vYE1BADth804PEtaL/4AGR+TOdZbuWKvyzPf33GU2zP0uBLJiW
	 sP+ichQkNHBV3kjoTMyE91gjTDyYiyqSmsgYTC8VaoyXUprngBCd9qKNwxxmRY+N2Toes
	 cCiulMvl5evrji0/tIibbtO71m1nRKEv8w+N4So+sFAQiA8Kw0s8xUnuvmezojRFp/u5y
	 usK+Z5LGDv9A/nvIAHEFteFohJb8fTHOwVHP69mfUxwNXNilD8flWOxA5PD6i/eQilA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
	b=BxxL0/XeARcjiVNNBhT52pj4GognwrucUBe4m8g2LLx64Mu0dzlr6PP4vZxuTYQmb/uY
	 Fg8hTzj4OLP3L8JqyHuoAs2n6jZKDhuMVdWNJgQEaqsaSQGysgH/YlZi701Lgmm4vCa8o
	 qOtNniDxg2AECCCMni+W22xL4L21fvGmosDvw7+831AQPwbf9XVZhZ3h6mFrt88qmBYob
	 bsxFWyd2z0fqibu6hm8fLDg+3BfQDQM7C9BHD5008UpiNqmPeNcR/A5BdNfYw+DbO5gpL
	 F90hVjhhMwefaspqbZKha9lpCeyv1WGTVbOg3Y2Nufq0v8pd3uh2yRlC3VgkmCWEptQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyBJquKu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C82606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 09:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyBJquKu
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so2591455e9.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 01:39:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796809154; cv=none;
        d=google.com; s=arc-20260327;
        b=mOJuj0SsNw3oxTjKR1xcsJwrZ4Gxr9ICFG+VZU4XYblxSUKGyATaa6PXmgUb6I25VD
         LMP3MRMFeP7hw7+C6y7GQ9v1ZdHXLGD+2swzFGua1Xr0xM375MJhaw12qVPxBoey7nsG
         1x3KjGb6MyR8XETY8axSw8DDApLJjqyclJ1OgJoiH0q4xwSDSKYquS+du2OdkRAZaMns
         MxKFZdFhZtwt38E9AmwcYWDmbZLPt7QU/DSblZZa4OsJVNyhguTuT2vicJwvSkkFWcQN
         ihWg//uccs6jCdeB8KqQp8Mb83D3W+ypq2uAFOXvFF/ewBhxlwVOSZgRDBfAWF+5gNP5
         CFFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
        fh=XwBGIoLBYIe3kBUEjO+oWk8k1zdB7VhyDUIWLAg/hNk=;
        b=HKaOdlyZRxFBoRVw94jTZKszNwjjJASEcFejJ8wBxndfkLM7wX/bKQ2yBtvOTA0rqx
         2mfHZN/YKFzqf3rcvqv2uWQsx++Z34J2/IOA//eLCnJCT/j8nFLe3lA2xO0lNaPhxBam
         mwg7fFMaUefgsTusoNP8yz1hCu0r3dRpvIZEZ97IA0OgupSzh9XPUtjB9sFdQ60XikbJ
         Q3dfFQwT+UD82sL4vCQr6vHtzSar6u8RZ71C0ubPBDGRtTfH3LVJYBMcGi/fFLp4BVfS
         Cwnw8WUTMCsyaiPVNbEAhxLuofDcA1SQ0GXiCGf9WgQoHQDJms6i7BSH2eOgKyQFtnIC
         q9uQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809154; x=1797413954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
        b=dyBJquKuBDlCmLT4y6WSJMNMYdJKVmQt1DhSQLLAJapq9jAJOMvS7qpow/Dgj28CcE
         umHGgwYBE2uEGg7uTYVFkr+fkl4LuYjfAOcqsB+FAinpc/oTD2xqoIDwMUm6ZAKwnra3
         jOVuZKgn4swStdVzz5oxIwsL4H9zbqF2wv3pf4zxEqY3+V5pmIVVKmyshpO0Rat4iVgJ
         ll5kwadSObNWLe6Ev9CQA0bOFwElL2YHhjErsW3pKRb6V4P8bKwG7PENTlGxMFaZuW1l
         BkaRSD4DbaikUl8xvHdbzcxHacVg+YbkvD4RNl8pf0CJIkoU3ZN2LxbmTxLZKdL8qBbY
         Quvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809154; x=1797413954;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
        b=hkXa64ePf9h3NV3Z32fXWLMnGPD2zN8SdVsUSRi3ZVP/QxjnoHTL2lsF2EfcjKl08O
         PNmzigMhMElKp/Lck4j6hKjrsAwh4OPEBzsqXUEPN/LHdlmSrj/irHTTKViX0SYViR9l
         1jyq6twsLbJuj9VY8525n+uw7mKKzRZz69KLRGM140adJf0oz78kvquHoRqDw7R1H8FL
         efqHH1pfO3WJlRye7Aofm0t3jI38SZhwoQ5RwFsdBB+QfhgZI5nlIdglZr8/Hppf6qrs
         yiQ+IA8BhY3iWTP0uhorvEUM6ZrIaU8NTH8pIJnVpa5jdSya2z10mulXr6uHJY11YJzQ
         bAWQ==
X-Forwarded-Encrypted: i=1; AL+hErF6ZR24ZlIeMNC5d5t2zabQ+knz6canyZw3hODLqHG7WZJ/DyyfnppLwKnFYES3CRvL4rLIxhtWs+9f69Jouvo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+033ErjT/Pf4k0aCw1LTA++SxQBY5qmCH77NsrVLYik1b4Ow9Z
	2vXALcN/15xLt5rmaLW1hvqpSS7L+C9UwMeYXni1et5sKTwOXym/Qkc0iuTAjgvQuxgDUMI9Fkv
	UzBFsEaKbNqXViGend8Eww4hBEUm9r5s=
X-Gm-Gg: AZFdTZeJeOHUdwTUXJg1SjlZWKaCYOGCmTd4p+JYm4PM0V8Y1QaEKVHxCppoMByT+B2
	B/58iJGdEiqmPPTPj5Bql2PqUWjjQ4WGwgzWIkxNNHJjG5bEIWpxKOZivduD/LVqv59MNSo/3fg
	H/XH5aT6sbmLtP21WWhYOfKLFULSx3D1E1MF4rpCZOdlL73Q5e5o4slVfSevNolpfnmUAxkjec+
	OiE9yzd52qy6Nw6CX+b7UXO9YYvaBrCIuLxnExdDGgPTDPoFJr1c1eB30IOlgAYUoGZaryDPkzT
	a6ER3JkhIWQgiUQxoTaZICfTrto8mMMwzNWElwgS91ZjRtkFYMkPYNVV1OB4Q4+4zSQaCQfyOfR
	xmxPmFMKOGhOVD2wgbaDDekLZYvqI6yPbAr95CsUpjBaWjZ8iCzLex1CgzpdzJ8Qb/NSvb8Gb2O
	Hc/+I2pKeWItmxxgARYlmLqy2MIFzs2VtcdOAJWlId4uJ4UekL/FWAGQ==
X-Received: by 2002:a05:600c:8b10:b0:4a3:59c9:a754 with SMTP id
 5b1f17b1804b1-4bc0ed294d9mr41900095e9.22.1796809153328; Wed, 09 Dec 2026
 01:39:13 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-12-kunwu.chan@gmail.com> <74127970-f09f-4ec1-928c-299191ebc56a@paulmck-laptop>
 <CAN_Opa9=PsAZ0Di5DtJKFsGZieD-H05FdPGwuNmWSqi40NsvkQ@mail.gmail.com> <9667be50-a523-486b-bc77-b053d8dd6d80@paulmck-laptop>
In-Reply-To: <9667be50-a523-486b-bc77-b053d8dd6d80@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 9 Dec 2026 17:39:00 +0800
X-Gm-Features: Aa3M54p7ofLpX_xbHDVr9PY2HjNZ0ebBpL2n30D965mlQ6ax_rusjtfWvtjr89s
Message-ID: <CAN_Opa-MesChhfoDQRXXodkoQf+aHgCZiAtjNPAPAgFBYfi3jg@mail.gmail.com>
Subject: Re: [PATCH 11/17] rcutorture: Add consecutive expedited waits per
 writer iteration
To: paulmck@kernel.org
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com, 
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org, 
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org, 
	shuah@kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:43=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Tue, Dec 08, 2026 at 03:20:40PM +0800, KunWu Chan wrote:
> > On Tue, Dec 8, 2026 at 2:55=E2=80=AFAM Paul E. McKenney <paulmck@kernel=
.org> wrote:
> > >
> > > On Wed, Dec 02, 2026 at 12:18:09AM +0800, Kunwu Chan wrote:
> > > > The writer normally delays and publishes a new object between
> > > > expedited waits. Allow multiple waits per iteration, defaulting to
> > > > one. Advance the retired-object pipeline after every wait.
> > >
> > > This looks like it does what it says, but the commit log doesn't tell
> > > use *why* it is doing what it says.  My guess it that you are looking
> > > to get better test coverage on your new SRCU fastpath, but the commit
> > > log should explicitly state this.  Especially if my guess is wrong!  =
;-)
> > >
> > > Even if my guess is correct, I am missing how this completely tests
> > > the interactions between the grace periods and the readers, given tha=
t
> > > the readers get the benefit of more than one grace period, which make=
s
> > > it less likely that a too-short-grace-period bug in the new fastpath
> > > would be detected.
> > >
> > > Or am I missing something subtle here?
> > >
> >
> > I had the idle SRCU fastpath in mind. You're right about the extra
> > waits. After the first wait returns, the writer advances the object it
> > just retired, so a reader still holding it can see its pipe count reach
> > 2. The extra waits don't retire another object.
> >
> > If we keep one object replacement per burst, I'd use the following
> > commit log in v2.
> >
> >     Exercise the idle SRCU expedited fastpath with back-to-back waits
> >     from the same torture writer. Add gp_exp_burst so the writer can
> >     issue these waits without the usual delay and object replacement
> >     between calls. Keep the default at one wait per iteration.
> >
> >     Advance the retired-object pipeline after each wait. The current
> >     object's pipe count stays at zero throughout the burst. If an extra
> >     wait returns too early for a reader already holding that object,
> >     the reader can exit during a later wait without the pipe-count
> >     check detecting the short GP.
> >
> > Would you prefer that I publish a new object before each wait in the
> > burst and skip only the usual writer delays? That would give each wait
> > a freshly retired object for readers to check.
>
> Or randomly choose the burst size, ranging from zero to the specified
> size, which would permit one run to test both extremes.

I went with that for v2. The writer still does the first wait before
adding the old object to the retirement pipeline. I kept gp_exp_burst
as the cap on the total, so with gp_exp_burst=3D64 the writer randomly
picks 0 to 63 extra waits.

In one SMALL KVM run with that setting, 133 iterations did just one
wait and 140 did all 64.

Thanks,
Kunwu

>
>                                                         Thanx, Paul
>
> > Thanks,
> > Kunwu
> >
> > >                                                         Thanx, Paul
> > >
> > > > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > > > ---
> > > >  Documentation/admin-guide/kernel-parameters.txt |  5 +++++
> > > >  kernel/rcu/rcutorture.c                         | 14 ++++++++++---=
-
> > > >  2 files changed, 15 insertions(+), 4 deletions(-)
> > > >
> > > > diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Docu=
mentation/admin-guide/kernel-parameters.txt
> > > > index a49523c52c75..b30a473a35a6 100644
> > > > --- a/Documentation/admin-guide/kernel-parameters.txt
> > > > +++ b/Documentation/admin-guide/kernel-parameters.txt
> > > > @@ -6148,6 +6148,11 @@ Kernel parameters
> > > >       rcutorture.gp_exp=3D [KNL]
> > > >                       Use expedited update-side primitives, if avai=
lable.
> > > >
> > > > +     rcutorture.gp_exp_burst=3D [KNL]
> > > > +                     Number of consecutive synchronous expedited w=
aits
> > > > +                     per writer iteration.  Defaults to one; value=
s below
> > > > +                     one also perform one update.
> > > > +
> > > >       rcutorture.gp_normal=3D [KNL]
> > > >                       Use normal (non-expedited) asynchronous
> > > >                       update-side primitives, if available.
> > > > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > > > index 3b01c2e5bb5a..8905abe8725e 100644
> > > > --- a/kernel/rcu/rcutorture.c
> > > > +++ b/kernel/rcu/rcutorture.c
> > > > @@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SE=
C / HZ,
> > > >  torture_param(int, gp_cond_wi_exp, 128,
> > > >                  "Wait interval for expedited conditional grace per=
iods, us (default 128 us)");
> > > >  torture_param(bool, gp_exp, false, "Use expedited GP wait primitiv=
es");
> > > > +torture_param(int, gp_exp_burst, 1, "Number of consecutive expedit=
ed waits (minimum 1)");
> > > >  torture_param(bool, gp_normal, false, "Use normal (non-expedited) =
GP wait primitives");
> > > >  torture_param(bool, gp_poll, false, "Use polling GP wait primitive=
s");
> > > >  torture_param(bool, gp_poll_exp, false, "Use polling expedited GP =
wait primitives");
> > > > @@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
> > > >                               break;
> > > >                       case RTWS_EXP_SYNC:
> > > >                               rcu_torture_writer_state =3D RTWS_EXP=
_SYNC;
> > > > +                             /* Retire the old object even at shut=
down. */
> > > >                               do_rtws_sync(&rand, cur_ops->exp_sync=
);
> > > >                               rcu_torture_pipe_update(old_rp);
> > > > +                             for (i =3D 1; i < gp_exp_burst && !to=
rture_must_stop(); i++) {
> > > > +                                     cond_resched();
> > > > +                                     do_rtws_sync(&rand, cur_ops->=
exp_sync);
> > > > +                                     rcu_torture_pipe_update(NULL)=
;
> > > > +                             }
> > > >                               break;
> > > >                       case RTWS_COND_GET:
> > > >                               rcu_torture_writer_state =3D RTWS_CON=
D_GET;
> > > > @@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
> > > >  static void
> > > >  rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, co=
nst char *tag)
> > > >  {
> > > > -     pr_alert("%s" TORTURE_FLAG
> > > > -              "--- %s: nreaders=3D%d nwriters=3D%d nfakewriters=3D=
%d "
> > > > +     pr_alert("%s%s--- %s: nreaders=3D%d nwriters=3D%d nfakewriter=
s=3D%d gp_exp_burst=3D%d "
> > > >                "stat_interval=3D%d verbose=3D%d test_no_idle_hz=3D%=
d "
> > > >                "shuffle_interval=3D%d stutter=3D%d irqreader=3D%d "
> > > >                "fqs_duration=3D%d fqs_holdoff=3D%d fqs_stutter=3D%d=
 "
> > > > @@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_tor=
ture_ops *cur_ops, const char *tag)
> > > >                "nocbs_nthreads=3D%d nocbs_toggle=3D%d "
> > > >                "test_nmis=3D%d nmi_calls=3D%d "
> > > >                "preempt_duration=3D%d preempt_interval=3D%d n_up_do=
wn=3D%d\n",
> > > > -              torture_type, tag, nrealreaders, nwriters, nrealfake=
writers,
> > > > -              stat_interval, verbose, test_no_idle_hz, shuffle_int=
erval,
> > > > +              torture_type, TORTURE_FLAG, tag, nrealreaders, nwrit=
ers, nrealfakewriters,
> > > > +              gp_exp_burst, stat_interval, verbose, test_no_idle_h=
z, shuffle_interval,
> > > >                stutter, irqreader, fqs_duration, fqs_holdoff, fqs_s=
tutter,
> > > >                test_boost, cur_ops->can_boost,
> > > >                test_boost_interval, test_boost_duration, test_boost=
_holdoff, shutdown_secs,
> > > > --
> > > > 2.43.0
> > > >
> >
