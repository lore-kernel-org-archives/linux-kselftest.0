Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797567999;
	b=sPJwpKFAqQR0VfFBKUCMnZJGlXBNkUxCs7Wx0esVxHuGft8ZoanxTfBED4a7YHS/p35D
	 hW8c5k/VRd6pPQ0+FNGryLi1pUqX0df74SCHOkvoIOM8ho4K6H+VTkFnqQFvISQoVGjnC
	 RsRq/rhT6BpMj+bjOapNZIYzpjmvKkyu8D6VNSnTG3GzYUDXhD1rk9t0P96SSYFOZBxFX
	 pAXWy7e/rw7WQVtWAk4sCxpyms1z/YzSE+9EAmN4FcQEvBBVSmYZds9ikYOj/o2j6IKKm
	 5sWKXphMSK3yb/kFCjzCqugxQNUDmPN0ahtOOiS/2DyIE7j1UpPYdKaJT/KxZvBOjOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
	b=hrNFMDtWAITClYxopCXRFYp5q/vdZ7qPO603nJ9voK6bCN1YH2Hp+tKx6pHYtwz+VVbM
	 tXXNNUBvATO+eGfA9kj3jM2l4q8js3gPSA988cM+lgNk69lexJ2HOnoSDONacyuqYltX2
	 +cQ7QHoHEtFtwG9so7Q5JSlXzPCx4O+KVTjp5q7m4YQKNvH9s6XwQjCIqVBlCszVmXNl3
	 wl3LlToXgiDM4kPRdOGUOGEERc1T6AG0Dbk41kSPXzQgff+ZN3YNDmwa5NXhKDwl2O4nA
	 Vd16Efy4Iee8DxeXKDmlKSNZ7l1YkqAGS5SRlnDlsoEMFvAuinuhVr9XbZw+k7ilMqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gz7QCIRM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F58606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 04:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F58606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gz7QCIRM
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-51f2e9e6987so128588b6e.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 20:26:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797567998; cv=none;
        d=google.com; s=arc-20260327;
        b=VRDGq4YmlotD3jHf9Y1qxRNL8O99H8/LUot6X/78HJhCDaxX2xoxIcX1QjyJAflotx
         b0a5krXFh6v5in6ZbNbnW82EJ4LkYa54heCGxmkeWwDgomi8StId43JXxZrAQ7P/zO4z
         06joVaE+w16xed/nUoV119mJv/2E8c19MgWZS5PpIy9UmZ7cVZxJdXNK8kxtCaFQFGve
         DnD4qmLjAel6ZRU5wkQUW4iDkdCNgX1NKjSovFZwMMtfn/RjaBGRY9/9hoM5A/C+Fn5F
         BmjqdhgXInOZhccMNcY7yp3+1vhqHXQ5oo03nHF8dQ6xidUygxjlCwzXhT1rp30lSatv
         RH6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
        fh=HLgcXRwedBLsNswo2HToalCjzpMoBEtQjD/7jujuQbw=;
        b=mPwGIM3Eip6yT06nCax7s8CUkYJnhreZ5j/Ijlq/gJIbUqyfMhv7CW7RogTBO7jWOw
         43bsicRwmCboviMmNBNAcHzzdqBBWbT103R/1a3W8iJ5VYddhyY5Zc2dNi9sOcfcN9G/
         CXDm/3BeD86wnt4HBRQasRBJ7sewFMGA8ZN8+F6ASKJ83dorq7Wp5MM+S0lH/ZF69Q0+
         u9m2D5OJSvATM0x2psIWIyS7znCJTmqaWxePGFORjnpnpbNy/strNvoGTYd1+y1mIl0H
         DLEzU+yGpJFcQOLHWkIe21mJfYsfEFtjZ0zKNOTfQJZffJrNc7++yRqV/opvM9facavw
         2MYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567998; x=1798172798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
        b=Gz7QCIRMIINim48oJZ+vzvlsOVO7WsYhktSqwmHKF+VV5/JBygAIwqr9u4v3YBAHU9
         0/uYUVP/UspeB7Y6S2+tcS/rpT49oE1NSDDoWz0/FED+bopSF+J9xEls/BarMgFcUbqj
         9vF1D95VxjAIS2tUyefqlHO+ZYwGIK1pE4rZyBgnh/eM2HNMOHwkD+3voW9bKTqPDlfo
         b+Xy76WJOTV+X6pqXxqqFVdmdQ8l9pnYIIYmmNiulbRZsOC2ShOfLt0NsU+4mJH4QmsP
         /+bauXEOkvgEJWdAieYmzEZqSGt5lm6kshMxBg3nWwiJPeI0/w4NNeubHee7An0RezKI
         AoZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567998; x=1798172798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pu4wHXzSux6bDdz5bCNc2JR/bN7WCQbaAypNr6yWOTE=;
        b=o5E37y//65SVK8QZQJR8JAa5DWv02XpKL+rxpk2BB/5RWopoHC+VNqhp86M8KKP3lU
         WPz4EC9TOLFo3sn8c4mK+I5MPqwcgWCTiplPGnmPHLFUT7QkdaYJoq97xDtxDyLvPClH
         nokf87vu9jDOns0XW9jqSKa2cuBbxKejRYDLYpGDM0R1q5e8iokF82ab420AinDQzusQ
         C76gl3r7QrdnB8Uw4QlWXBRjLQkKY+XbJiwUNj15tIMfTgsxuPoL2/ovvaSP26P665uJ
         cACn+h86cU4XAjxEwq+Kzh4qUH4PJa8rsrAYYVdG/3yhUsrYxnSZub5rwmKwDWebwUCB
         nvxw==
X-Forwarded-Encrypted: i=1; AL+hErG4h1QGP8+xgZnaaonQsbqlFpAyne3R65eZsC4PRl1uj3TkraKFRbppNwksNRPpNK9yrYU7eAFvohSQG1N/9Fk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHEVKw8nKO5Eat0cb2uMiHiTxfjn4Jf/ZeKcFD5L613xuC4Oha
	EuNCvGrZM+GGJJjLkDI44wn5HTOjxuyVIauXR6CoUs24SNDG/pK6ET50oNxuSj/19z9h1YHDHr6
	ZmWvR4MFTxBKTce+ju3XCSllCbjo+77c=
X-Gm-Gg: AZFdTZf2gda8gMXyB8dlNSesMcgeWY2SpfWoZP7Sw/W6EFOmOvLYhpp6rwKLyxH23A1
	sdeNz32JD2hjGpyUvvAabz9n/EP0Y/Yg+k9G4gywSdrngSb759ywxM2ZG7qLy+uYjFMDHX9K6sK
	V520WGd09q0ax6BwEPn1imgAtZ3G0UMwyRBBl7+NoFFbqxK702Z8N5lSpuG+vj1mYnL9Be7rbFj
	fgHpcvR1MDzpsmX1DsDv3cfWb7a5UJbykFJl3stQNlhcMGU3yDWnyQRFODRjGff01i4RC55fT1o
	jz/UmIAP8SOwmtfaodXt83KdhJZBI3ZzpF8pt2VvqfYBbv8SwA4zB5k0A8cmEkSKkQNwne2bu9x
	kr4B0qvn3/tgaQoEH5aiI3tVYI6c3if2RfQl5Mdi0JQoV6qdzIbEWnJh3Xkvtk+9NWSVHwGkaN4
	eQdBe17AxNhRhZ3uzsvtr/IP247za1Mt3aetyQpzK0874jKwqxEG7R2xkRd0TXWiMNhEwY5Nmow
	Pyqtg9DsPJD2JWyDTG6lJD0
X-Received: by 2002:a05:6808:bc7:b0:568:195a:3bb0 with SMTP id
 5614622812f47-582536dbb13mr3328536b6e.23.1797567997784; Thu, 17 Dec 2026
 20:26:37 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn>
 <20261215150638636_z2YqVy3AvrARk4IJItSg@zte.com.cn> <ayKTzIMKpln-n-dD@fedora-laptop>
 <1797484374.ab37f673ca09@bacik.io>
In-Reply-To: <1797484374.ab37f673ca09@bacik.io>
From: Ming Lei <tom.leiming@gmail.com>
Date: Fri, 18 Dec 2026 05:26:26 +0100
X-Gm-Features: Aa3M54oVUa1Dbs8rL45ZqVYk7p_9U0smxL6TwA3dVZzFbg10U-DfXpWeejxqCuM
Message-ID: <CACVXFVP5B-ynxnjZX6D5hKWHQRJVOSH59m+FB=PJP78sYD+Q=w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ublk: cancel commands left pending during recovery
To: Josef Bacik <josef@bacik.io>
Cc: shao.mingyin@zte.com.cn, axboe@kernel.dk, linux-block@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Josef,

On Thu, Dec 17, 2026 at 5:51=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> On Wed, Dec 16, 2026 at 02:36:12PM +0100, Ming Lei wrote:
> > But they have one cause, the same as the late COMMIT fixed by
> > b79225a8965f: QUIESCE_DEV scans while ublk server still owns requests.
> > ublk_wait_for_idle_io() should prevent that, and it never waits:
> > blk_mq_tagset_busy_iter() only walks started requests, and
> > ublk_count_busy_req() only counts the ones which are not started.
> >
> > So I'd rather fix the wait, instead of manipulating io->flags in
> > ->queue_rq() code path, which is too fragile to go.
>
> Ming, everything after this paragraph is from my agent. I wanted to get t=
his to you in case it changes things, I've only read through it to make sur=
e it was coherent.
>
> I tried it, and there are three things it doesn't cover yet.
>
> 1. FUA writes, if the device has a volatile cache but no FUA, like kublk'=
s
> loop target.  Without a scheduler the write keeps its tag after we've end=
ed
> it, and it's still started until the post-flush is done.  But that can't =
be
> dispatched while the queue is quiesced, so QUIESCE_DEV times out.
>
> STOP_DEV has the same problem on a recoverable device, also without your
> patch, and that one hangs for good.

Confirmed. Your reproducer hangs STOP_DEV on master too, and
QUIESCE_DEV returns -EBUSY in most runs.

> ublk_wait_tagset_rqs_idle() waits for
> the same write, without a timeout and with ub->mutex held:
>
>     kublk add -t loop -r 1 img
>     echo none > /sys/block/ublkb0/queue/scheduler
>     fio --name=3Dw --filename=3D/dev/ublkb0 --rw=3Drandwrite --bs=3D4k \
>         --direct=3D1 --ioengine=3Dio_uring --iodepth=3D8 --sync=3Ddsync \
>         --time_based --runtime=3D60 &
>     kublk stop -n 0
>
> It has to be async, because a sync write doesn't use FUA if the device
> doesn't have it.  Calling blk_mq_set_request_complete() before we end the
> request, and only waiting for requests that are MQ_RQ_IN_FLIGHT, fixes bo=
th
> for me.

Agreed. The next version does it in two or merged one patch:

- ublk marks a request complete before ending it, as
  blk_mq_complete_request() does for other drivers. This also keeps
  the timeout handler off the parked write.

- STOP_DEV and QUIESCE_DEV wait only for MQ_RQ_IN_FLIGHT requests.

With them your reproducer passes 10/10 for both STOP_DEV and
QUIESCE_DEV. I'll add your Suggested-by and Reported-by.


>
> > +     if (!ret) {
> > +             /* make a command stored before its request went idle vis=
ible */
> > +             if (file)
> > +                     synchronize_rcu();
> > +             ublk_cancel_dev(ub, !!file);
> > +     }
>
> 2. This still cancels if the device isn't live.  If the server died and a
> new one is fetching its commands for recovery, they're taken away from it=
.
> The device still goes live, and then an I/O on one of those tags oopses i=
n
> ublk_queue_rq(), because io->cmd is NULL.  It should only cancel if there=
's
> a file.

Agreed. It is a standalone fix in the next version: pin ublk char
device under ub->mutex and cancel only with it held, as
ublk_stop_dev() does.

>
> 3. Nothing changes with UBLK_F_BATCH_IO.  If you quiesce a recoverable
> device there while it's doing I/O, the I/O fails with -EIO, because
> ublk_batch_cancel_queue() sets ->force_abort.

Right, it is an existing issue and this series doesn't touch the batch
path.

>
> I can send patches for these on top of yours if you want.

Thanks! 1 and 2 will be in the next version. A patch for 3 on top
would be welcome.


Thanks,
Ming
