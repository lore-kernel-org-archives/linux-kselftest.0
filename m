Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797298296;
	b=wLMoQ2D4nAdpZH+x2bLZqV5Ek8UEc2hiTmmCLK2KirAadCFGY2GI4Xv+S+FqtGlVpSPu
	 fD+XfdpQLzOHW7OgeeGlwL3Otdb6F7lF+e0G1DQHRKKOyp5p1fcO3G3BVQqGw6U+csjWG
	 On6trUiJI+NAny/t1mLWChqe1LDZNcgp0L3vFpoe8Wz2Zh4VBTgjzoltXv1U3V9Q+8d++
	 Q7Oem2Ld6ondzgzAQgbiMLWTCubF2Hi+MurZOSScvz1Ll5ptnU8Nhz6lkj70B1kr5ueHK
	 Z+Dx61WrWgOqX3ZQf9MXP1U1oN0ulTa/z6s6bcR7ySo50zXTRivxHuisoCqQzsa/fxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=moE5TKbKR8oPFJpyVOPT9TrNJhtQFCbjUP5i+kE4PJI=;
	b=cBk5dHwG6MRnX13tI/XJPhUFreWbxVPdvuU+daXIeZ1vnpiCmvKYg2eNJb5WNsRwPD8a
	 cjlr0JTg3YynYeMCIf5CuhdO2fX6yLk0CVChbvb7db6HK++f1nG8/zZ+I8X7Pc0xXn8m+
	 O4JP9oEB+P3+qvX7XNJ/8SB6QdO8+KFHMXULI0y4AyUGjMgyS0KXwPPeuIlS06m3pwCHo
	 muTAyZmeOljdrfMueR8TlBfNz0I4b04zjxsezDnEUKw5nYoczM+N46OAxPGuHQcL6+Rm1
	 oA+F4iOe6R4IRrj/wLRLb+RmOFLttwW1T5Yv/hvp2dcyZMmlQTc/cOxgnfZfCA+C9uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0I7pwyH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BCE606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 01:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0I7pwyH
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso89741f8f.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 17:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797298294; cv=none;
        d=google.com; s=arc-20260327;
        b=sXM+HDnF1UJOrejI6rOFpDullXeusUl36O0bCfmRqAZyn5TmGxzNVgIKHQiuuPvVuy
         lDVSfCLJZd9qpXU661HeGQ3KNhkWjk6DfwLtWokwa/W/Bw3qark9iO8338qt98NYW5l/
         z1rVxIpe+sjLl1ifW2vXS9BJAgdjViAoaPMAMMQn8T8mijrNwk6VZKclg7EiV+F0FkS3
         NEg9kVAihIRHPNEPnFHSnszobmgqa2CUJjbzYtkBo6Edq1HKKNC6bEcHuSj1sT129tKq
         G4+iFB2yoi30EIA//wqtXU7Ndi8PqFJxtXG0Ps1i9Ls3QTXjdlkqUvIyDLwqoP07AJs1
         dskA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=moE5TKbKR8oPFJpyVOPT9TrNJhtQFCbjUP5i+kE4PJI=;
        fh=jENlK3ZdAhy3faxmFgNROHUtqs39gQ5yeNJleeEm9OQ=;
        b=V9uQj47abv4cwm1lTovUFQnVQChtIgNh1VACM87V5TN8ySyp0AU1Zjxx+hMO0tE4N7
         3uHGAGY/YNwn9W3ryM+JSnMB/msOqYNzqaQvijDmBzzT1O34mgLO6uzWxr0XOmnn/HH/
         9jCkY8bdml/E8pYtqaFG1AN8t2fxOm4B8AHXl2QvzgPxUMiCKHErfbN46bRzhFkkYMjk
         dq8rhhT3dk+47gQGmNh84H/O6PxN8niMHN5y4aZfsWcX7U6BwGp2WzSaWeO3HoHfG16h
         1tQBUcenbXOpuACG3xBsj5/aenIULJEyfIbGX99xlPw54ADgPclFQrtfwJ1JtsHRgdo8
         CiaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298294; x=1797903094; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=moE5TKbKR8oPFJpyVOPT9TrNJhtQFCbjUP5i+kE4PJI=;
        b=d0I7pwyHdplHy1IoC97XDmi413ulxlFt26Glqy11g5/o0/EQfpT18D1sbYhhgPwseA
         MQETC5352C9aVfBtDPgW+mLyeNq6p/CT5d4pW6DwjUNhtkSj0EKVKB5jxKG+aZr51UA4
         0dDOjGHa9bAm1gj2MBowKYlfFuVLF4dc/mWxsUtkw3AFabhmdOmwzXWHW7lzHsJ5i0tI
         pdeQWWaOy6yjKZpUHELKP1Y7QbdOzGgXBxubrfkzISXtT4qvxb8lbJpU9+jrWob3E+3u
         vq2BRT7k7i9m3qBG/OfzQKWoWTFGjeNNuyBthdKK8H8CYlvVZBYutJxxcp0PD+Sb2ee2
         7V6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298294; x=1797903094;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=moE5TKbKR8oPFJpyVOPT9TrNJhtQFCbjUP5i+kE4PJI=;
        b=zP2evqtZ+AVgn3WHQDXeynvg4ONHN+gIMhPf5WLq8yRNudV/L6285jfvWNCDtIT8UI
         +h3FoxftCcVzMIlLNyak1OmwqNsGl0sPjAX86Pt6eWRVVZx4dJIiay48q5ZI4/DGxzVX
         SLcwssA936SS5R4hxZ7OYnmlWtJtmL3ro5s0Tb/1xBwoXTCZrh9VzBUIrm+hxNLQItay
         yyV30TbaVV0IqhDUEEmp327XrOs+S8m2iRw/DMwcj++lgZnnNNdDSWqxbdP7ffZSizsu
         YgYQ9HPB/d5XEV4aQD6F0fLkS6kDo5DR2Vk8gu35zuacKwlS20qCJ6Z/qQNXcL6UCJT8
         8hPQ==
X-Forwarded-Encrypted: i=1; AL+hErHi5gP9PEfQKx+u9Mr7z+lzM8xDbtv8MxfhifTXrZbICpzKWNe531G1HyLJN+Tdxdv66jYa+Ib/XXYAVJaTmNs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyGNt9NOpABXq1vdGKkzmnJhGowsLIRWfB+7tBrPZCd27vYL6e
	xdzoNiiQ7QoPv4VjSrYaKYKFcltkESXB/5FtOH4z05+qzjyyYGwmLdx20ycSSfaWtNrRRTyvZZE
	rAAd6xcTdenDkc07b9axStbTe0GOUDTc=
X-Gm-Gg: AZFdTZdw2sXd9L5v3IRz+juDINbBxwEdwH4QQKI0wQZo2wOKKghvX9iR3h033UvjOLg
	LYVLqT93G0w9H5pltXk979fI6/5CoDjVra7sTF4clH0XhxsqP92zoGln5845IyLCAK+WSgCyF0G
	m6ennjZBZiQRKBsNXddpcQUkJVGKkyOr9B9+PClVUqB6NLtrKzCcz1s1+dNvmQrbx8lsAsrr2k7
	aOL3ZmQZ9ZrxC29f7sI+RFR2LNuGufPPz1tWJkGlKP8SmdjtuiQlq9m69K7p/KxWtNAN4Tuoycq
	C1pIeNbLW0uc59g0wBOEzgERmkUKYbtVk9Z5ffOV7c0UKhN0pQRkYR5Nf0BlkJet0vy1RK/eqse
	3SxwPRcpPhD9W9C3vL8lrkHL/7rsY9FBpm0SwKJrF/6FIWVHrWL6ph73Gavzu0aDsfh2Un1X6ct
	WoicBRJkVQr/v8E6qW70tx
X-Received: by 2002:a05:6000:420a:b0:4e5:1d33:66b5 with SMTP id
 ffacd0b85a97d-4e92530c731mr716349f8f.32.1797298294097; Mon, 14 Dec 2026
 17:31:34 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com> <20261208-fuse-fixes-for-7-5-v1-6-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-6-eb4f38af7c76@bsbernd.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Mon, 14 Dec 2026 17:31:22 -0800
X-Gm-Features: Aa3M54o9IyIJ6uBE9UuN5O8EKHM4rwvMIrkUi6rRhk3zjgtuCe2a6W4ywubIUSM
Message-ID: <CAJnrk1b2-WGrOobzcdH7Fd-SECdQzNcVRm0vf08z_xp+mnozJQ@mail.gmail.com>
Subject: Re: [PATCH 6/9] fuse: reject cross-ring commits for zero-copy queues
To: bernd@bsbernd.com
Cc: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
	Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Miklos Szeredi <mszeredi@redhat.com>, 
	Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
	minki Jung <minki@luxferre.cc>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:26=E2=80=AFPM Bernd Schubert via B4 Relay
<devnull+bernd.bsbernd.com@kernel.org> wrote:
>
> From: minki Jung <minki@luxferre.cc>
>
> FUSE zero-copy request pages are registered as a fixed buffer in the
> io_uring context that fetches the request. The fetch command completes
> before userspace submits COMMIT_AND_FETCH, which sets ent->cmd to the
> new command. A commit from another context then unregisters the wrong
> buffer table, leaving the original registration accessible after the
> client request completes.

imo it would be simplest if we could enforce this restriction for any
queue, not just a zero copy enabled one, but I think it's too late for
that due to backwards compatibility.

>
> Bind a zero-copy queue to the io_uring context that adds it. Reject
> REGISTER and COMMIT_AND_FETCH from another context with -EXDEV.
>
> [Bernd:
>  - check the io_uring context per queue, not per request, as suggested
>    by Joanne Koong
>  - compare io_uring_cmd_ctx_handle() and drop the new io_uring instance
>    ID
>  - also reject REGISTER from another context, as its entries could
>    never commit
> ]
>
> Fixes: 43f8343858eb ("fuse: add zero-copy over io-uring")

maybe a cc stable tag here too?

> Signed-off-by: minki Jung <minki@luxferre.cc>
> Signed-off-by: Bernd Schubert <bernd@bsbernd.com>
> ---
>  fs/fuse/dev_uring.c   | 22 ++++++++++++++++++----
>  fs/fuse/dev_uring_i.h |  3 +++
>  2 files changed, 21 insertions(+), 4 deletions(-)
>
> diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
> index 70ba0096fd0a..54f9fc92306d 100644
> --- a/fs/fuse/dev_uring.c
> +++ b/fs/fuse/dev_uring.c
> @@ -382,7 +382,7 @@ void fuse_uring_conn_init(struct fuse_chan *fch)
>  }
>
>  static struct fuse_ring_queue *fuse_uring_create_queue(struct fuse_ring =
*ring,
> -                                                      int qid, bool zero=
_copy,
> +                                                      int qid, void *zer=
o_copy_ctx,
>                                                        bool fail_if_exist=
s)
>  {
>         struct fuse_chan *fch =3D ring->chan;
> @@ -401,7 +401,8 @@ static struct fuse_ring_queue *fuse_uring_create_queu=
e(struct fuse_ring *ring,
>         queue->qid =3D qid;
>         queue->ring =3D ring;
>         spin_lock_init(&queue->lock);
> -       queue->zero_copy =3D zero_copy;
> +       queue->zero_copy =3D zero_copy_ctx !=3D NULL;
> +       queue->zero_copy_ctx =3D zero_copy_ctx;

Is "queue->zero_copy" redundant now? I think we can just use
zero_copy_ctx !=3D NULL to determine whether zero copy is enabled on the
queue or not

Thanks,
Joanne
