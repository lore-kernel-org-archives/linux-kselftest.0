Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714454;
	b=AI7ocPTJ8IT0nwQTFQP1uVNoax3IpAPRFeH7c6zFPkqxpWvlFvWAlajxIcA1QU5mHzBO
	 w0M4xGbGu/q7etp1u0R+AGRdqG9Kzy2u8/nGrPNCDCZvkvc0kwFZ3d/ohTNgsSxwF/dXQ
	 qhtMJ/ivTHY5F1PCU6lKX+6eorOhlhbCn42cKLcZH2tWRvJKxllV770YDcFIZz/PqPTUp
	 3XIG8B2Q1UzGCUhDgJdKSzeCxJJ7aReqEx/SFi8q/4STKYQRQZmdKrf+FdE71AJ0tlpAW
	 rxC7c+j0xLngY5xkhzm6CsOGgDP8c8IBBvW65elfED4I49Ed6H+HGKK7VtpHlPUrG0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
	b=M0opqsyGypgdmy4MOPMZAFByN2/RyjVFBYnfxa4UcXarbUoRk8U5S8+eAzCxvbYuRA9Y
	 UvMWUGJNF2M9MmTcmrivMgLcLVDPtC+6UIf5oQbFKOLgEmSl8YMoI0Avj+9S1pXswsCIL
	 jbNuHbqdjxnK1Py42GTVRJOZxWSGuDr/AEo8ukYOTyYvQdnR/+oOFYsjAIliyta+55MLU
	 gk9x0BqNcDkzj/ltXKX9KrVXAI03nTxxUFkGngPD2aMbblxA2OJabiEdf+5Qql95HV9cy
	 bMwQHDHyoqzZXBAiDFNNHPzrcx2Z9cwpy4F6/UW9S9S6d25O3tPLGRbd3+i43HmmH5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeZqTfQj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E430606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 07:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E430606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeZqTfQj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6247315e9.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 23:20:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714453; cv=none;
        d=google.com; s=arc-20260327;
        b=OeJ90KAr/65lqdwPPw+Zm7N8QdJ68hkJFhct/d8A5os7r9l1rRLpyMA8s4lKMhU+Qu
         BzbaXhyHHZT2KZ/Kdd3ETbkfW36A3/5yRgdnzaP6qUDVm0Efb/g3/Y2wC5pZrYVikSxj
         dcWMMNjH+s2To/2+Jeu58zQNl26x4ktgoS7z+BxxhU+HyYx5ynIcaggQ7PDj7RQO4nBD
         9GQ9DEKBMqj8i2z+oart8kzIhZrWQyzs39LCroQzALcH3cDVjKDU1vDH/h4TChQPJODt
         t/VRl5XkJbBCu2uubRryu3u6KrEtXR65cmCTaa7WKTsHuF/ndehmZEX8BNrDSBMicF35
         lLPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
        fh=fELoudMDEPbv7kbqnl+PZ3Oa7G+/FnbojDtIgQXTuHc=;
        b=U2keCfq8iImXGXlkD7if6SUCgSGk/8aVn1CnGGGBFmPHH1EMcyaV0IVHhEpWpkkpRd
         tV+d5lWzISABjoHq+tfP/EB9pjYiE2BR5xoK/r8i5RnDW262tIjvoU5IfBZLC0P+O56A
         3A73P+iW/18URewzKPBbYBGRIFPoXQmjMygf2eJ2kFomGp+AsysqcW/iXe1GdVgqUSap
         ltyjtgIwbIkBpv9HFzgFR/L9LTBgBqU96kkBJ4oi8m2zstXAr19DcoBmQCNZqU7KFUkC
         ygaBE1OxaO594q76s+d2WJrTh3urSovq9/w4HF9OsHE2U/FS/fxODehSw4UE/o2vpOEq
         S9rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714453; x=1797319253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
        b=eeZqTfQj9hzQfwX6wXgbeJWLhuMUbvSkhQjq3WpFSxtFSvLrcKUPBFmvf8EDnrqR5d
         3fE9h3+MSHVgAgjtMbaL8Mzvd75P/QcU7owcw8XJyCmx/kKLlzDQLRhWiQGLq6hiVZuk
         7B+VsDacf/r3qH1Y6ih6rbbsw3tII/c+zCgZi/jW1jldrs00jtuqY7dYmGFFHCYGbd5P
         frd9kx1O+q1kSCYTa+uYi5TBh5y3y7dOPq99EKrBl/1UK1P5FqzSFonNNeFXB6rkZgu3
         d+qIOi33ykKklbF0UQf7UnvRvSwMZi0bizFwunO0zxujUa4ntXHVErQuFuSg60zkWDzf
         IBpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714453; x=1797319253;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
        b=qxVowhx2mDwujNLl+ajslB9HRX2F4Jb9fOgeAnOXqEZpXaMBL6pJkqWrlTJsTQp2vR
         CGaYTQT+hFN38K/3pIeSUkuGTLb/S61DrcJuySbtMHxJTWJ5UKRoqV62jOu/1tW0QXvW
         PxI3mFk9/tkl0p5xIOs4WlNfscN/U1iXJJkt4/7Z8Exkzu3S+l2nI+s891SVZmtFOj0g
         MsulUXysBTuBkYyqehGFym3h5krrbcTIc+2KshpRuP8xBwDLA4opX9BoCbhYOfyowr/N
         ybX9wCX+2YgALCRXctH+npkvtJtK6uoiahNe//TpB/MjrK/LZ9cAgVsIZ8IA/SielF+q
         dKzQ==
X-Forwarded-Encrypted: i=1; AL+hErHt0EqnZ1tP02bzly3bCUBjejT7Ta9VDKkpEE37YtngRC4goM5XkEnmv6LHiZ14n8r3c/x5HDj/XzosoKomOP4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O12XOTKlyuiUXHrbAlanfpyijjGDJacNtA6oPZqJlvV5Xki+d
	Ylhcw7s86NzZf/nDnBS4q1V1QPv1/ZAbhlvjZXxbjh8IsnKy4ODvuwwwfmQ0G3uFooF9omG4VoB
	IQpz5GaWdq4DiS0zVtpi0nIars//0PbM=
X-Gm-Gg: AZFdTZf/LL67puXlrWUN1qQ8dY3IPQEBaV6c1BjCfAt1OudXpKw5/OeCmIdeijrKMjK
	AclvbqtYpErI2csp5tTB8aTH6aG6NSmYxETB/ayudALYoU+vuP3yyky9xliTlDBkq/4b+eON/1w
	8wE1wgGew5r0eT7nQqwAPaLDaLywatj/0gH6+IZHdojBoiUl4IxRp1A4+likcK2i5b6AF77//KQ
	0Bm07Lr3c32rEBIsXEqHF2b6GkXV0i5Ad/UWZBst2VlnvoiRMsAuA0x/1wJS1+/aIt/6Utrwwj2
	2CK3jrmD57zBwHP+ss5F8VKDWF6X3C8SCMKyiuIoRztqhjhHb197ejdqFwLI7L03s+bjL6Gt89K
	KMYxGMUsq1PcDuL66Gb88+PINOgIQQWoXgDO6JEfQTETzaqgcO5H77X9oBA/oxxhjNR47lW3BJq
	NbV/91WuJtUxflocsuhXJwLflOQuVACCB2ZrqsCLc=
X-Received: by 2002:a05:600c:a51:b0:4a2:526b:d40f with SMTP id
 5b1f17b1804b1-4bc06b422abmr39693295e9.0.1796714452044; Mon, 07 Dec 2026
 23:20:52 -0800 (PST)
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
In-Reply-To: <74127970-f09f-4ec1-928c-299191ebc56a@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 15:20:40 +0800
X-Gm-Features: Aa3M54qTkDNzLL6CHlHULHq7e7HmMMwb0axK16D0FCsT9Z6e0y3FTuEdPahrIUM
Message-ID: <CAN_Opa9=PsAZ0Di5DtJKFsGZieD-H05FdPGwuNmWSqi40NsvkQ@mail.gmail.com>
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

On Tue, Dec 8, 2026 at 2:55=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:18:09AM +0800, Kunwu Chan wrote:
> > The writer normally delays and publishes a new object between
> > expedited waits. Allow multiple waits per iteration, defaulting to
> > one. Advance the retired-object pipeline after every wait.
>
> This looks like it does what it says, but the commit log doesn't tell
> use *why* it is doing what it says.  My guess it that you are looking
> to get better test coverage on your new SRCU fastpath, but the commit
> log should explicitly state this.  Especially if my guess is wrong!  ;-)
>
> Even if my guess is correct, I am missing how this completely tests
> the interactions between the grace periods and the readers, given that
> the readers get the benefit of more than one grace period, which makes
> it less likely that a too-short-grace-period bug in the new fastpath
> would be detected.
>
> Or am I missing something subtle here?
>

I had the idle SRCU fastpath in mind. You're right about the extra
waits. After the first wait returns, the writer advances the object it
just retired, so a reader still holding it can see its pipe count reach
2. The extra waits don't retire another object.

If we keep one object replacement per burst, I'd use the following
commit log in v2.

    Exercise the idle SRCU expedited fastpath with back-to-back waits
    from the same torture writer. Add gp_exp_burst so the writer can
    issue these waits without the usual delay and object replacement
    between calls. Keep the default at one wait per iteration.

    Advance the retired-object pipeline after each wait. The current
    object's pipe count stays at zero throughout the burst. If an extra
    wait returns too early for a reader already holding that object,
    the reader can exit during a later wait without the pipe-count
    check detecting the short GP.

Would you prefer that I publish a new object before each wait in the
burst and skip only the usual writer delays? That would give each wait
a freshly retired object for readers to check.

Thanks,
Kunwu

>                                                         Thanx, Paul
>
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > ---
> >  Documentation/admin-guide/kernel-parameters.txt |  5 +++++
> >  kernel/rcu/rcutorture.c                         | 14 ++++++++++----
> >  2 files changed, 15 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Document=
ation/admin-guide/kernel-parameters.txt
> > index a49523c52c75..b30a473a35a6 100644
> > --- a/Documentation/admin-guide/kernel-parameters.txt
> > +++ b/Documentation/admin-guide/kernel-parameters.txt
> > @@ -6148,6 +6148,11 @@ Kernel parameters
> >       rcutorture.gp_exp=3D [KNL]
> >                       Use expedited update-side primitives, if availabl=
e.
> >
> > +     rcutorture.gp_exp_burst=3D [KNL]
> > +                     Number of consecutive synchronous expedited waits
> > +                     per writer iteration.  Defaults to one; values be=
low
> > +                     one also perform one update.
> > +
> >       rcutorture.gp_normal=3D [KNL]
> >                       Use normal (non-expedited) asynchronous
> >                       update-side primitives, if available.
> > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > index 3b01c2e5bb5a..8905abe8725e 100644
> > --- a/kernel/rcu/rcutorture.c
> > +++ b/kernel/rcu/rcutorture.c
> > @@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / =
HZ,
> >  torture_param(int, gp_cond_wi_exp, 128,
> >                  "Wait interval for expedited conditional grace periods=
, us (default 128 us)");
> >  torture_param(bool, gp_exp, false, "Use expedited GP wait primitives")=
;
> > +torture_param(int, gp_exp_burst, 1, "Number of consecutive expedited w=
aits (minimum 1)");
> >  torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP w=
ait primitives");
> >  torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
> >  torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait=
 primitives");
> > @@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
> >                               break;
> >                       case RTWS_EXP_SYNC:
> >                               rcu_torture_writer_state =3D RTWS_EXP_SYN=
C;
> > +                             /* Retire the old object even at shutdown=
. */
> >                               do_rtws_sync(&rand, cur_ops->exp_sync);
> >                               rcu_torture_pipe_update(old_rp);
> > +                             for (i =3D 1; i < gp_exp_burst && !tortur=
e_must_stop(); i++) {
> > +                                     cond_resched();
> > +                                     do_rtws_sync(&rand, cur_ops->exp_=
sync);
> > +                                     rcu_torture_pipe_update(NULL);
> > +                             }
> >                               break;
> >                       case RTWS_COND_GET:
> >                               rcu_torture_writer_state =3D RTWS_COND_GE=
T;
> > @@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
> >  static void
> >  rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const =
char *tag)
> >  {
> > -     pr_alert("%s" TORTURE_FLAG
> > -              "--- %s: nreaders=3D%d nwriters=3D%d nfakewriters=3D%d "
> > +     pr_alert("%s%s--- %s: nreaders=3D%d nwriters=3D%d nfakewriters=3D=
%d gp_exp_burst=3D%d "
> >                "stat_interval=3D%d verbose=3D%d test_no_idle_hz=3D%d "
> >                "shuffle_interval=3D%d stutter=3D%d irqreader=3D%d "
> >                "fqs_duration=3D%d fqs_holdoff=3D%d fqs_stutter=3D%d "
> > @@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_torture=
_ops *cur_ops, const char *tag)
> >                "nocbs_nthreads=3D%d nocbs_toggle=3D%d "
> >                "test_nmis=3D%d nmi_calls=3D%d "
> >                "preempt_duration=3D%d preempt_interval=3D%d n_up_down=
=3D%d\n",
> > -              torture_type, tag, nrealreaders, nwriters, nrealfakewrit=
ers,
> > -              stat_interval, verbose, test_no_idle_hz, shuffle_interva=
l,
> > +              torture_type, TORTURE_FLAG, tag, nrealreaders, nwriters,=
 nrealfakewriters,
> > +              gp_exp_burst, stat_interval, verbose, test_no_idle_hz, s=
huffle_interval,
> >                stutter, irqreader, fqs_duration, fqs_holdoff, fqs_stutt=
er,
> >                test_boost, cur_ops->can_boost,
> >                test_boost_interval, test_boost_duration, test_boost_hol=
doff, shutdown_secs,
> > --
> > 2.43.0
> >
