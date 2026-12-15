Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367279;
	b=Skded/Yhc8HCsoDVZZP95Ju9cCioYamida5VNSVP4+F7zvlVAb+5DmoAxCNyrNlKVbJl
	 L4QWLhcVsEAxMll/Re2mEOwy4xiEzhSTQhK2XHrCdruJ427y3cgxQ7je9MAXbnkXvsRMK
	 DOYohRer5JruIQFCqryf+dB2cI1E3UUH3DWgnwE8jnpQCFOpVrr5bDZljrw77476mgmEn
	 ZVitRT29jFVCnm4QR06RbfjNxy0zlMncAfYSGYnaLCE+yg0YrWgwxcUr9y+aaFqFc/32t
	 oy+HFdfOePo8Of0BpvYjuvmpuJxk4kwsQH0FPdmg3VS1h9g8e+MruSpMg1EDbzOn4Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
	b=k78uPzGVyGqUpumbcB3WYUiIABEuqnVFVFYcczb2WRF8PVi5YYGq4edjSoGgvrHpA2JD
	 h0JQCvXInibKFUj7qnkQ0n81HM0kn+brxdviTwSqNbG/u1hQfp2ST8FwNpnCyyyjIHZJJ
	 FgHA6l6KjDjHJd0GhuKJgbJzNPUSfJIuvwrdvMaNzAA/fJIjpzDv9/KOBQVigwweDykm+
	 nJ7qRXFvYDk1bLifSa1f/Iv4G3NY49gnycSzCcKTqm2w9NJHhmQ06ZL1XXXrkEQ9/4iBW
	 QgsbbEIiJXvXFiYMgdDBApW9cL4mAn29lSqS4PmmUBpRI70PopukeGGmT97pYbPX/bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNPzethr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4997B606A321
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 20:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4997B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNPzethr
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso955583f8f.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 12:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797367277; cv=none;
        d=google.com; s=arc-20260327;
        b=moFZKbBC4aFjTDJRWNoIGhOb6xFKgtYFddIHv3uZQ4/fLnVhHX+exl5dAEuqv4gtSb
         +Gak9xUDFOMV5UNJNjVJQwZOFEityv7TqlARJqcBSnZYlyXg885wHf1I/zDYUB00L68o
         bu2wL783ypLKmxBh5p/itqduE10RhUNxbKcJgb4U+XsQ0egbJUjqFyQLcdeouI1dL4FH
         eOfrSoG3gY9aM+ZNX7BRG2ozg9uffMBVRec+jtYkWrpm+0FgXcbRVXAtc9iBQeW33d5i
         TcLHJUaeGh/WgZhpONGRqwZB6xD2ljsiiFr03gSPdhUhlyc3rbZURFcKOpFCl7Qg1vpj
         SGFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
        fh=xMCed97QHGA8r4s7boSBB74SVAVQrb7lIDiOwVqN1TI=;
        b=aMcA3aqo/O6AULa6HseEExQeu7Ksns0Y0Bi6EfHe0WHwd6Bg8VI8r61JdE4KIHfkvI
         wzqK+VKFF9yXGSN5UCALSoAiBDh+kTEl3A78vMH/wBDuK6iVa0hjiKuCmtve85eC9Y2D
         Ib3cwL67dw1c3QJ4JKQ4NwGoQixVgJ1iBDBa4W87YTTa6C26RoZ+LMYPrhXXNf/udzYF
         itTd/RYWIo1nSHw/vASJE7pnYFCmfZ6k3Yf3PeTsLOoUS6DCVPnxWXM9sqBAUGfOrrJv
         uXCvEnVmaY9UrcBnAHHnGMDPXGA+SwedWddwGvh8yNkqJpzVmWagi/IK9SP2bK4jlYSw
         NGlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797367277; x=1797972077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
        b=TNPzethrhMY9JY+IA7wD6HayM45gp7Y6c56cJlDWWqxg9Ww6zmDsyf+mCmzetvBpKo
         rMOai/+ti3i+Jf5Olz2u+ybYAt8Lf++xSt/UmHpe3v1H+OtQ8ro7jUVnCy7+ZW7jvVIM
         dvZ1bW5cjm1KbgdxNJGqkL3HkbhdeydhvAYPkKygFj+5mr7VpH+jB1IKsNic5U0mApeC
         AxSAFZ3GV7TsAgKjzpvk5kegmvUwlwCNSIB4rja97xW1IigNVUu/0/UXtvUApTFuBBmf
         uGdXDX7w7EA+2mjvFKmb6BZUqrUqIXT77gmkyXcTthmLhIXP6wD6V/FmsbsMMnf7MALd
         00+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367277; x=1797972077;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
        b=aNVFIGAUjs4fPqL6Grw/Zr4MDUg8Ma7V5LeLd5ohJSUfUfYVa1IFWmVscLCT1BVyJo
         cuOFfD7L8tu6Y9FIIljol+wNmJaX9ieckV4UXVmL3nGQ3Fl8mEHucOyySguoYRzMzzLe
         5TpFD/c7WmqfmJ4u8sQd75AX6Q5eFtUwPcjpj+R7RCLPzzfaiZyvUOrTXCMQeju3e+c5
         DrGObCFLixSa/gUtcNvxOy0pBw3d7yPs6V7dFIGer8rym/yeiIqIhOdn7kFSLngi80q6
         pXoL8tAAkptur3gGsSC2r8Ssj5mDZi92eM7l6gFm0NQ9GdVVTXc0s1++ewhUTpzKIChs
         Uqrg==
X-Forwarded-Encrypted: i=1; AL+hErE5/AAaLwvjrNycOmiVQ9h6oKfUUdegTuD6drSFQZI5aM1rmvtpTjQ77teX/B/U+kO90YIvSH0xXYQi3+fkbkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgapxM4ho5fkZ62SH4egp9QR4pMUdzcPh8JFLPNVOEedY6w3Py
	XB1hat/5UgL6PlRb+PpPOvoyr9kxcDPYqu47MHrS6QNW6aha71wwflKtcigujqmea38IEz81SSm
	vSzbfZ3N2G7PT0YDIMhQT0Bw1W/EWIrE=
X-Gm-Gg: AZFdTZdg1XZaCTMl7na3nTaQqyZsfc4AoLS9zuVauta+mkV0lXE5lxoHMarCoafDmvE
	7HMGE8cYNulOkI7j24vKL65Ofx+kv4zEhZSxjTGWMSFG0k0CJLRdV0cm9JR0uHIRn12WvmkxOYy
	MTRe5zdyOIBKKcqnBjQ0tj096cdmmQg8kppVv8Z0Y0b10hqqUmiwGKtMC2CjVWWXyN8v2ouXAAP
	DGCRv7gSwP/ZW9ULuQ9yFwk0qEaeYQ5EXq5i+2Fn+EtMgtmlN+DTTZUHAjQ1GZ8Ulhv9oiUe7+F
	BqtHjFgWicYSsrLbnvisT44/mx41K7kRYrFeJu0pQPQAqyxEzJkM8tSHR+5M52pDsVuvP0TvTqj
	v0/IrcUXX/WBfzSZhVbeT5fhd/f3hQUhW+lUI7gCkJ/V4BmhAsdyrvjfLu79sPV09kvAi/h+SOg
	wsZPXCXJT2AsVxH0dvhXxhzLLwqD7fPfGZgZWGlPEf
X-Received: by 2002:a05:6000:3111:b0:4e5:d5a4:a85c with SMTP id
 ffacd0b85a97d-4ea7f388d8bmr66168f8f.43.1797367277491; Tue, 15 Dec 2026
 12:41:17 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com> <20261208-fuse-fixes-for-7-5-v1-2-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-2-eb4f38af7c76@bsbernd.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Tue, 15 Dec 2026 12:41:05 -0800
X-Gm-Features: Aa3M54qjmam_Gk5s77lcHU4SQy8FkQp0AEBwi9LcYatECtDPm9Q3owhGYh5iEGg
Message-ID: <CAJnrk1Yb4=b30D-EyE4YxqZ4SCTvTCzgXrskEB8haza=94GsAA@mail.gmail.com>
Subject: Re: [PATCH 2/9] fuse-uring: run commands issued without uring_lock
 from task work
To: bernd@bsbernd.com
Cc: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
	Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Miklos Szeredi <mszeredi@redhat.com>, 
	Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
	stable@vger.kernel.org, Lee Seong Hyeon <ihopenre@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:26=E2=80=AFPM Bernd Schubert via B4 Relay
<devnull+bernd.bsbernd.com@kernel.org> wrote:
>
> From: Bernd Schubert <bernd@bsbernd.com>
>
> A FUSE server that set IOSQE_ASYNC on a COMMIT_AND_FETCH SQE had the
> commit issued from an io-wq worker, without uring_lock.
> fuse_uring_send() completed cmd A after dropping queue->lock, while A
> was still on the io-uring cancelable list.
>
> The server could commit the next request on the same entry with cmd B
> before A completed. fuse_uring_cancel() runs under uring_lock, which
> did not keep it away from the io-wq worker:
>
>   CPU0 (io-wq, IOSQE_ASYNC, cmd A)      CPU1 (server)
>
>   fuse_uring_commit_fetch(A)
>     fuse_uring_send(ent, A)
>       spin_lock(&queue->lock)
>       ent->state =3D FRRS_USERSPACE
>       ent->cmd =3D NULL
>       fuse_uring_add_to_pq(ent)
>       spin_unlock(&queue->lock)
>                                         fuse_uring_commit_fetch(B)
>                                           ent->cmd =3D B
>                                           fuse_uring_ent_avail(ent)
>                                             ent->state =3D FRRS_AVAILABLE
>                                         io_uring_release()
>                                           fuse_uring_cancel(A)
>                                             ent->state =3D=3D FRRS_AVAILA=
BLE
>                                             io_uring_cmd_done(A, -ENOTCON=
N)
>                                             kfree(ent)
>       io_uring_cmd_done(A, 0)
>         // A completed twice
>                                           fuse_uring_cancel(B)
>                                             uring_cmd_to_ring_ent(B)
>                                             // use-after-free of ent
>
> Solution is to re-enqueue requests to task work, similar to how
> ublk_drv handles it.
> Generic recommendation is that IOSQE_ASYNC should not be used for FUSE
> SQEs, there is no gain: the queues are per core, and an io-wq worker adds
> a thread switch per command.
>
> Fixes: b6236c8407cb ("fuse: {io-uring} Prevent mount point hang on fuse-s=
erver termination")
> Fixes: 198f45eeb9f7 ("fuse-uring: fix moving cancelled entry to ent_in_us=
erspace list")
> Cc: stable@vger.kernel.org
> Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
> Signed-off-by: Bernd Schubert <bernd@bsbernd.com>
> ---
>  fs/fuse/dev_uring.c | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)

Reviewed-by: Joanne Koong <joannelkoong@gmail.com>

imo longer term, I think the more robust solution would be to
completely unlink the cmd and the entry under queue->lock when the
request is handed to the server (eg clearing the pdu's ent pointer
together when we clear ent->cmd) and having cancel only act on an
entry its cmd still owns.

Thanks,
Joanne
