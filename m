Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797296390;
	b=LraxtWXR4j2Gw2NkxURneVmltUvwVuhfMJj6XO+6XgzTcXZTrL4cfuHA2EvSapMBc9ku
	 uxzfC/3dYwnBtErPo4bYcIqbSsCO/LKwH1TF2u1Ip+5uaC0Cg7MH3I0+0gtsb16E3sBEF
	 qL4PgoNKrZC624YZg+3zUIT6yjhDz7BVmHpGJxehledg/NRyB+xGlhoCYWkRbZf1NcS+c
	 fs7wrFjbzSAtYO3IPICDAxfb059sYOqgMJQrQvscv3nEsOcZpfX41Bwv312lz/iL6E0xs
	 0nWC82BvBO9I1+JpV6CB8VfLTF/2KRjknyPAReQzwGBb8pSQBE50g7g9Ws1+dQVWpBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
	b=hCkHzl9iykWcMY7P8os7SVccnm7P17m8wjeR99P0QtsJpc8jG8o2BUaYud39vuFLbsmu
	 fRWBoTNxOGVc2gp42Tkwv7Ie4Q4HzaO4+Q/XEUSPmdtTXTq2oiFriZylowyksPb1txURq
	 02ZNaRNAFOcVwuZGe9TRfN9MDhevkHVDrhT9YVC5hZEHlqiyPtrg5FGz0p9tXftROdSzF
	 5z2GCBgNhmVsqZqdlFlQ+IWtG5Q8fFfasrtzvcRPGWlAxZfJbjGmDOZNaB4BGxpYR6ks3
	 cxGPPWFkZsGPELtIFPq9gAORifrDc/sSRf1tFaqXtGV5W1j3z5rp+3GsmPq2tnjG5cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/GSl6nV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9CE606A321
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 00:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9CE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/GSl6nV
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so2149035e9.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 16:59:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797296388; cv=none;
        d=google.com; s=arc-20260327;
        b=GbDXdhzYF4PW1JSmNmNx7YAe67mjG07e9W5uvki942vfuqbp1Z59KR8etW8MEsAKv5
         LLruBtNMxt5qy1Xefy0LYysvgcdfXX9H0so5G2B6f1t1HR0MgIgXPDeCQ1YIdr8qtR/t
         5QVktB7115GPD8tLRY8kyYM5CzHhNfEsJ+k8Rum8BhJLhSdGIB2et3BaZH4NtYwHcS8c
         nlMIothldVRzqmPl49ucHSwcDO9kPk/EaVeO7+2Kqvi13RlJ9eo7jwv/Y7EQyeZM1qF3
         YXEc+IIW7kgoLdp3Rz8ypDyq9EYHkJ3MNlIyep1mFAAW2iBRIFuRP0zO406der1XTEsW
         MQ6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
        fh=5K6v8eQ2Q1relwuLtP7uSb/O89ZlJCqkKaJwgcpRI2o=;
        b=MVWf/FOCz1H8p/BDKeUvoTrK1XFamAo5dql2YCZjIFbrNS7BJXnPadV7jSwweIExc9
         1guojHUW8/ehCefYEjUUFh+sIR9Jm6H6rKFGVPDVUA6abko/VaHLG/5TSQhinDOT6RFX
         57wKd3DY7EurvexZjJBpvhTzPHFOgzqVM/7SVuRDzotx427UHb1PDHjjTooS7vGxjlQz
         ijHE2iE7gaz+7+vZtr+61dPpSnk7nK+/X0+0B5rKbfGOtUO/52MGtTWjNSiEJJ0VJ1Qr
         UkpQAFUrwEukeo+MIS9DVxlBOhU2/QmS7khwy1VDgMBxZBmpbSUr7LBYA9X6DNv5sT4D
         12kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797296388; x=1797901188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
        b=l/GSl6nVcfNqCK1lo0DNvAU43sas6hZbXbyCxwjFLeRPI4PHoiOJ3jMpSqBt54y9fW
         lXlvE4hM1chA01dqRhGwjCRls2TIOUwZ1YeNEDcyA3Zas8jdudy4VzZusdGmGrmmP0Zl
         8pPgJJuK0aLAfN0Y+qvGLBnSmyGckFY8Ltsom7QpwsxxPCtZsy8rUMi2GpD/A89zx0gT
         h7R1MrZXgLJbTG96HqVLU87l3w+Lp0NuLIVj0sMGKaWzNUL3NykLzKhMgGYwGbeLrk5I
         9G0IymRI5k9bdzZ8VmfBJ7pOYy4s8Lw8dKvveKH7qRt6cieL1+lQ7+OBTftfhVgWSCr8
         u3/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296388; x=1797901188;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
        b=Mx+tFhcQaecSqMFv2q09qbFwYyKj5IOQh1QTFQUKoKxYa1DOZpGSCbN6jJml5X5Lf+
         aGKimTJ0rd3+nIWS5BEO7sb0S/lLVNFdhRJ3heJYWv7oHGiC0owJgib0Iiugbvm8/qmL
         io4izjDtAd/QG8wRoVbgsJaFBzw1sk1HESJvgD45TB46H4iGvvdixX79r+Q0bMAhGd0f
         Gj0Prx/6ez7snuNf/Ik5Fk6uKrrdRfEvIJtwwPsPlSivrS3V8zauiJKXzGkcSMc6ZmWQ
         5BSLJARmaCBz4t+7EJ2f5YFe8dj1lrn6bD4ZF/FaD6JVV2HkDQW4xCVtzbUR6qmGF4nE
         ahqA==
X-Forwarded-Encrypted: i=1; AL+hErGzCMs6HMlXu8e413oc4UcNKHXqbhKECiHf+iO70SVU1Aaipg+ZcBc/tBupfU7umTljeiDF9ZeyPICoMpkoxCA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yrhZFvOtYSUYutBidlcQUEdGfxFF3pgmAHe6dPk1MN8A0dHDZ
	e/ixsbJVVWb4+lP8s/SDZ/3rS0WyGSKxVGxnT6XurJxrRQgdShhZDgfbnId6msODDOPKLrOjLCM
	zafj0KmSnpqEDArenIIOZdKXwoJuC7Hw=
X-Gm-Gg: AZFdTZceqsdKqp1TSip/FGrNK1Y7VWmCW4rHOlYtKtplie5DT33vyzfVeiblsxRuXSt
	Cw1cPkoF3M0vH3XUwaOfe5+actCv141EsWBOtSSVck4c1iCbxI0yTsb8eNgx0VuWu+Vmni+I9RX
	7p3/fL5hqYZQJBL2xVDZ4TOe/CLIhzSSXTlzbH2qMCDEri4QbsO7SxR+WfaA7kt2M9M7ZpoTlVc
	og6YMF67O3BCbo4f3KpzH2iub9Zn4evE4TOgqEMOJol2GCp0ktgKg+EWfAmaPLUI8AK4XmsYFnh
	9OSx3x10X/0cncBD36tL5zbi66TlFOiHzK0P20sKQOYbNLV8auHilNU5btPtUAJRH4BXyBcJUWn
	nS8oPHVBcZkgeNvFUUi9Ux5dlHEwXcYqrDIECFfEFhIOSaBjnir00+grnn4HYzQ0mYVXnuV7jH+
	WoknADMbmrM2AEQiEJ63g=
X-Received: by 2002:a05:600c:19c9:b0:4bb:e402:33ae with SMTP id
 5b1f17b1804b1-4bc368965fdmr151570505e9.16.1797296388322; Mon, 14 Dec 2026
 16:59:48 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com> <20261208-fuse-fixes-for-7-5-v1-4-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-4-eb4f38af7c76@bsbernd.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Mon, 14 Dec 2026 16:59:36 -0800
X-Gm-Features: Aa3M54oV1nma8eoiOxk7oWRFOJRvAmFc3IBoSuj6bF0y7XWZ2_o_puOu8Pzeswc
Message-ID: <CAJnrk1YiZLuofnD9Q_iRbir=Q-f3rajiV6Z52GdNNbGN2Kx7BQ@mail.gmail.com>
Subject: Re: [PATCH 4/9] fuse: io-uring: end the request of a pending send on abort
To: bernd@bsbernd.com
Cc: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
	Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Miklos Szeredi <mszeredi@redhat.com>, 
	Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
	Justin Oberdorf <joberdorf@ddn.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:26=E2=80=AFPM Bernd Schubert via B4 Relay
<devnull+bernd.bsbernd.com@kernel.org> wrote:
>
> From: Justin Oberdorf <joberdorf@ddn.com>
>
> fuse_uring_queue_fuse_req() and fuse_uring_queue_bq_req() assigned a
> request to a ring entry and dispatched the send as task work in the
> server's task. Until that task work ran, the request was on no list.
>
> A stopped server (SIGSTOP, a frozen cgroup) never ran that task work.
> The request timeout aborted the connection, but the abort did not end
> the request. The caller stayed in request_wait_answer() until the
> server was continued or killed. With FUSE_HAS_SYNCFS the caller is
> sync(2), so one stopped server blocked every sync on the host.
>
> Reproducer, with libfuse 3.18's example/passthrough_ll:
>
>   echo 10 > /proc/sys/fs/fuse/default_request_timeout
>   passthrough_ll -f -o io_uring -o source=3D/some/dir /mnt/x &
>   cat /mnt/x/file          # the ring serves
>   kill -STOP $!
>   stat /mnt/x/file         # from another shell
>
> With this patch the stat returns ECONNABORTED after the timeout, while
> the server is still stopped.
>
> Entries whose send waits in task work get the state
> FRRS_FUSE_REQ_PENDING_SEND. The abort ends their requests and marks
> the entries FRRS_TEARDOWN. fuse_uring_send_in_task() then releases
> the entry without ending the request a second time.
>
> [Bernd:
>  - put FRRS_FUSE_REQ_PENDING_SEND entries on their own list,
>    ent_pending_send, instead of ent_w_req_queue
>  - end their requests in fuse_uring_abort_end_queue_requests() and
>    mark the entries FRRS_TEARDOWN, instead of a separate function
>    that only cleared the request of the entry
>  - fuse_uring_send_in_task() keeps its if/else and decides from the
>    entry state, not from the stopped queue; the cmd of an aborted
>    entry completes with -ECANCELED
> ]
>
> Fixes: c2c9af9a0b13 ("fuse: Allow to queue fg requests through io-uring")
> Cc: stable@vger.kernel.org
> Signed-off-by: Justin Oberdorf <joberdorf@ddn.com>
> ---
>  fs/fuse/dev_uring.c   | 50 +++++++++++++++++++++++++++++++++++++++++++++=
+++--
>  fs/fuse/dev_uring_i.h |  9 +++++++++
>  2 files changed, 57 insertions(+), 2 deletions(-)

As I understand it, the problem is this flow:
* the request gets assigned an entry at queueing time
(fuse_uring_queue_fuse_req() / fuse_uring_queue_bq_req())
* assigning the request takes it off fuse_req_queue and clears FR_PENDING
* if the server is stopped and its task work never runs, the request
is on no request list, so abort doesn't end it and a caller that gets
SIGKILL keeps waiting uninterruptibly

Would it be a simpler solution to assign the request to the entry when
the task work runs in the server's task instead? That would mirror how
/dev/fuse requests stay pending until the server reads them. A request
waiting on a stopped server would then just be an ordinary queued
request, which means the abort, timeout check, and
fuse_uring_remove_pending_req() can all handle it without changes and
we don't need the new list or the abort/task-work handoff. It also has
the added benefit of keeping the caller killable when no request
timeout is set.

WDYT?

Thanks,
Joanne
