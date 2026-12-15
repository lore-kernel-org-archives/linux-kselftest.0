Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302187;
	b=WW9l7vj8HpcFg64Pn+595qG8JoxTWhEfCTQvb15V8msJgsGLnKDe6WymDs0bp1CvOgbY
	 3JhdR5baeQ9Wq9esNTzggXKwcdHzQiRixxR9rlWFlKXT3Gp/1YxGnfzIy0NPwlKEyxXeL
	 Hd8sak3GKHGdySFrmllzRQC13r8N7F74O9SbfE3MgaSJ2J2OFh6g4Qp1DBnJIYZmstjjq
	 p3dd8JQWtZmqIiMbWEx53G5BeOAi3r0NIVV7xkNTlJpig1+MTucMQkt5y9uk8sJa7yzL/
	 gc8DwAc7sjJU4KDojOhS8bYgESsLCYweaHYg7q8r4GO/quxutpS/hoTEVIC3Io3rpbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZfLM3Y+j1wRqP0cHFDgLJ2oVCVIi+yPmFeY4+JH1MkI=;
	b=XDKP95/oIJRdasbGVzbeqydjkXMWGP002vYD9blPfsUHd1vy8uw05W5CHDZBk87zbvfU
	 4cpZHUGpxiDyQxC6TJCBzHbvLX7a9kYpHisL1nEnHHsy3PqFc2QW1wkvq1ZDYDqqxdvYH
	 tPiV++X1hCWiMpoTD3KvmCa3HZ62yrPVYOLEC+1SV2V8hMVyS4v5e4toWemhcaFyxSaFI
	 ALUzruqzdJQ170y4dmTd1kJ72hC1hsd2C94pnxmBsSLa4W5iGScKtv13YNxiFiGg2N+mo
	 TgrKa9S7/ilMK6aedd2XfGqGck3vEvuzIhPJRvyqUZI+JAF/LqxisC2K67OOMKJYCZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAP03fjd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F964606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 02:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F964606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAP03fjd
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so130544f8f.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:36:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797302185; cv=none;
        d=google.com; s=arc-20260327;
        b=e540YVBSAoJsC32eWMcYiFNmAXa7TR6zs5J2BostFHFXeDRzOPZmJ43vuMpEHHqlhv
         Psl8si8FDgznsGZEqBd1zhe+CM7QOHxAWtexKHEk1igTADpASsG4rJeCaxskVmcxCTOc
         /flhReyMu4W36Z29sj0a/yBtuBvkJCTuSWAiOdp/6eO124+AQPLrBJ842h80XLinv3Zk
         978ron3lWN+CI2fUXlH5WPF9ENZTDOu0ET/l7jv3Pm3Gy7p4mJAyEYWUFdumxtooohhy
         j8I9ybXmwMyuz/5/7cOJxewFwS93DJzSqcUjSlZEp5jUTTT/5flUGUZHBlyRtUcBHsmh
         ockQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZfLM3Y+j1wRqP0cHFDgLJ2oVCVIi+yPmFeY4+JH1MkI=;
        fh=ziOOWrbNKDy/mWWZPsVOvtwAOWTIJIY2qk9o5DTe5DI=;
        b=Y69D7s0xCCElcX1WqV7pVj+C3I2HaeI07zaKUfHJxpGZdclrBWsnpzqGycp5xfGf6D
         XAAyiqHz/VHin2SzMszw2WjR2CmXYZ16DcMasrMT1OMOxWIoNVNIZid3dIjH5ofEwqBQ
         YNnNOpP4XLv2bP1jU0hG/H4t8sYTLPyODENpIFU0a9kdmyyGogOeIx0aKoggD29BpV7a
         dgEftyvY+uyLm+DUzu3dkW9mvT5VsB3krzTCNYciLQeAlD+hGIyqWvKqtEsf2Bg+xvQ6
         lfMiY0j4b+ero/KvzqDGVzxz8gwg3ZOWsS7f9t4ufCYty2Hxv9hsmVGOFMA6L5PfzakO
         Ybug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302185; x=1797906985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZfLM3Y+j1wRqP0cHFDgLJ2oVCVIi+yPmFeY4+JH1MkI=;
        b=OAP03fjdT5056IaU4lVZBt1/5SpSdglnZ+zlE4QzRFGctSi4ONYSehrX1K0AisddBF
         /4TRgodIDilEYo3pZdJPf2Xsi5cHlGQ2P4ZGzgKYVUIoytWHRHXXyNNyjpaCpvKyEvem
         nnR+cs+73QejJawrciwghoGpKBrb6quxp/e4Jwg7PmDgxaoqAoaYY1+UTvdJqV/C4T47
         RmfPLNZSK29ew1B+bYtAcZPaDsDjQ3qDHsHvc9ZAxhYhwfkn7Wx041C5EWyTS9UGFU6z
         zSw1UDNJdrnRP1i1Pv5KJJui3eyD51HUWgo9nuIrmhzmxd7bHftlTA15gwV0BmZfqdxN
         Guog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302185; x=1797906985;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZfLM3Y+j1wRqP0cHFDgLJ2oVCVIi+yPmFeY4+JH1MkI=;
        b=ZnPjucHOcZ44IiEPMzk28Tv/IKVw2pvLmKjkVb8p3zKAlz0gyxbcuBLoqyeQcHuEUk
         SexWnBxX6VtnmEe+uTPRqR4J0KIVoOOad1rP35gRETDV63xflbI2/iuwnnUfQnnzNnOt
         oFeepaPxunOucOpZPoYeyNgLLPF/7R6W+JMT5zHu59l5ZJFwcGShIjVvTu7VlwlJMy4T
         6Qt8gN3m+QTPgozXpxZwmv9TKuaEys1DVQ8dN1G2UefoC7hnCyu5zarD95wuIOcl0nQ/
         JTChIwNzNXNaH2Ls6hgXss5Yvh94peWlptPgr6ukwu5O1wY/zdvhJJthH5rsmSEjOFKO
         8ylg==
X-Forwarded-Encrypted: i=1; AL+hErGtgoO1HpLr5C4Y0t9mF95416RIXLd+LOkj/eppGYF/FpywcXm6DpgekFV6BIb45cElVOcnFg52FmZ1o6gM9U4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAb63eRlj+qF42ESk1vepfVbxNN+JEdPWlEXLtJuMd9OiDNou4
	kbOPV3vJas9Q1WJCDEjl6HHb8us70LEyku+yWMEA86dk1977uQIezGeRyan18HkMP4fg20MTGYi
	12nCSaX+sfD9MFBpJ4z1fMBF19xwA/Pk=
X-Gm-Gg: AZFdTZcgJ8bMNp6X1tmw9WUbYWdht0hj+am862NgNjAv0e8TKkdKENeUm5dASew9nC8
	ek69DHkw3dOTYQMXGnuugsDonyeZQhddozuUEPRPsON7rchha0AFHAllkr3gjhULl7DvXiQ2IUh
	gCbG9qfYCMWDMkqUU2mx+qoTbWew3nIBrXJAjfqg/0vHVnmEgylK9FW2f7BpbprDr+PS04OUOXq
	/3bMqwVZW5TmQ++ogRz1XlXKne0S7pCtOWqXG0TA0NVGJ8OQnbTeKqpENIGEIt5zFXUVppCsk46
	sLY445iAYoagJlWxtbPCCD50cqqzvkoYVxKmiIdbof9XNJs1qFx1Z04nAYoJdP834H9m5bR/v12
	2DawUL+QDtiCgl+EBXLC6Nf39kY/FXo0B+aU8B7vqWYb9xukH82Fi7NgLkciUasyqBW4iyYRTfi
	WP7oikYyJzUBzdRHZbhrQ=
X-Received: by 2002:a05:6000:178a:b0:4bc:9b4e:62a0 with SMTP id
 ffacd0b85a97d-4e9240c7e5bmr980911f8f.32.1797302185619; Mon, 14 Dec 2026
 18:36:25 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com> <20261208-fuse-fixes-for-7-5-v1-8-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-8-eb4f38af7c76@bsbernd.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Mon, 14 Dec 2026 18:36:13 -0800
X-Gm-Features: Aa3M54qL1t8mgcEwh0ZgAJj7xxSF5yNsFD_pw7MnWBoTXfvMU15nWVJNahnM22w
Message-ID: <CAJnrk1bKOMCeJDUHTi=uFuXBt9VxO_GHqWuC-3LR=UDve92pew@mail.gmail.com>
Subject: Re: [PATCH 8/9] fuse: {io-uring} End zero-copy requests on buffer release
To: bernd@bsbernd.com
Cc: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
	Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Miklos Szeredi <mszeredi@redhat.com>, 
	Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:26=E2=80=AFPM Bernd Schubert via B4 Relay
<devnull+bernd.bsbernd.com@kernel.org> wrote:
>
> From: Bernd Schubert <bernd@bsbernd.com>
>
> Prevent a silent data corruption when the fuse server accesses a
> zero-copy buffer after the application's read()/write() call has
> returned to the application.
>
> A zero-copy FUSE_READ or FUSE_WRITE registers the application's pages
> as a fixed buffer in the fuse server's io_uring. The fuse server fills
> them with READ_FIXED from its backing store, or stores them with
> WRITE_FIXED. With direct IO the pages are the application's buffer,
> else page cache pages.
>
> - connection abort while reads/writes are in flight
> - read() returns -ECONNABORTED to the application. The application
>   handles the error, but does not abort and puts other data into
>   these buffers.
> - Fuse abort does not stop the fuse server or its io_uring immediately.
>   {READ,WRITE}_FIXED still accesses the registered buffer, either
>   overwriting the new data or storing it in the backing store. No
>   error is reported.
>
> Solution is to add an io-uring ref counter into struct fuse_req, that
> has a reference for the ring-entry and the io-uring buffer.
>
> The selftest zero_copy_release checks that read() does not return
> while the fuse server still holds the registered pages.
>
> Signed-off-by: Bernd Schubert <bernd@bsbernd.com>

Should cc stable be added here?

> ---
>  fs/fuse/dev_uring.c                                | 25 ++++++++++++++--
>  fs/fuse/fuse_dev_i.h                               |  6 ++++
>  .../selftests/filesystems/fuse/fuse_uring_test.c   | 34 ++++++++++++++++=
++++++

Should the selftest be split into a separate patch?

>  3 files changed, 63 insertions(+), 2 deletions(-)
>
> diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
> index a8eba46a3e51..256e9ea50d90 100644
> --- a/fs/fuse/fuse_dev_i.h
> +++ b/fs/fuse/fuse_dev_i.h
> @@ -81,6 +81,12 @@ struct fuse_req {
>         /** @count: refcount */
>         refcount_t count;
>
> +       /**
> +        * @uring_end_cnt: fuse-io-uring holders that must drop it before=
 the
> +        * request ends
> +        */
> +       refcount_t uring_end_cnt;
> +

What about storing the refcount in "struct fuse_zero_copy_bvs" instead?

Thanks,
Joanne
