Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752208;
	b=hLSbUnUJiRrqTNE/7zX/ulUHym375sz6i4ixTSIW3TY4NjgO3xWH7hajHTfUDN9rzaky
	 PtybDBd9Aarvge7TSapq4/afCVa7t5OB4pO0a3qhCurekXEif8oqBqd5YMCdJKBPKakSn
	 r7YBwAxX9XvaH9FD9h9oSezmZ0/lBgXvSpyiGrCbiwNxtXWy3MEw7Z+sIHHoUd4d3JppW
	 AYwxn9IxzFPCJCd37rjPEZxetbIr8I291I17lEXlzKHj1WALUGePJb10CY18pQZaJNRHt
	 1sLEQxw0MlZzW5HStRzRegzX84KxLOJJEWUcX0YwYq2DzC+KBPbzcbQCCGpG2scJKmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xDLnoqCHkonUr1ky91VkDpsBb7QX+/vkvGSxR/S8OYc=;
	b=GfXIWryN7ayFdUaaOMvVtfdfHbsShSzV9zljG9GXD5HAoDSPGdMzg5++sdJykT+FYDmh
	 4yt860P4p6yHUd7xltIzytQaFZ51xTeBNqjnQJIJgif47pr/LKwp5mgTnTm/yROkG9BI4
	 b7Oo4S+oyO9mgupGIdgvZhwb3eMM1WBUFnKig0mjwg+Reo829/1oOo5zlhnBpnp5m9XiI
	 DdH/Ok2KuDJ8IWGMlolWtZxUVmv+8ZbaxdPIeVico3g8JKErOHw6WvcT9t0LMtTbaeKoH
	 aKwTX2MIeD8ljo6KFpbBtmdKPOP5NXTG1P9R2hRLq6f2biIfpHWX7lwLiRr7arH4xnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ESloOkBM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7682A606A335
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 17:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7682A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ESloOkBM
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-53b7a2ec68bso87b6e.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 09:50:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752206; cv=none;
        d=google.com; s=arc-20260327;
        b=byJy+sbdf7qzevc4zpzNKNrH4v2FKEg3sKydVtdPP7K3gfog7aDJpniUs00RMgwZLe
         cjiFxWV0AEjkJaev6WH71bkIJnpHsT7qkf90HvDaWpCk4u/f1Y5/hMfcWilpE+WuBM81
         HmEHrvu5ZzfBPVX4UX4QXNy9Kc9UoBN535B/2RtWvTN8V0n94mfFWAa7Q/UTJNdohc+T
         OcCu7hIz3Fam2q7+38mcJOe47SNAQ0jdG9BS7qMqQPzkbLBj7geiqbNCGUeSm0OmiZTs
         +nixBYM9iQ52LCoAlRh1Nw3rzt0bbconmes8CtrLHjOWK7+c+QR4GBY68zrRDodJLroo
         hfbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xDLnoqCHkonUr1ky91VkDpsBb7QX+/vkvGSxR/S8OYc=;
        fh=EfeRZFYNU4Rxgt4od7or3OdRAIoqcEZfiiyXC8cFfrQ=;
        b=JhpLtlo7d7Op7fkrvhXhNaBh5OXLf7Mpl9lyw3ZSvBqt720xgnuCEC8IhzD077vP1+
         /Z3w6CzohMu8hlHx/5ptgfecnkGfH28j/a1dexkfe10z/y0XbObQt101kLNaX1A6NYqZ
         5GPWC5+Aq1DuA/Q22LgOsNLZ6BTgf9m3dhYPFwsMujLMb7W+myTfCEMRDddylstnYDX6
         xJXj0OgsW8LszsT5lm/FyQ8MOsQwb80IzASqxlz2aO2/U22o/hCtVt0k9ZZUtIKkbzoE
         evHj5zs29lKw4vg2599QypPm6aJDozl/xJwXkxsf9rvt90va2Z8eGgbPtpXaFun60XxW
         Y3nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796752206; x=1797357006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xDLnoqCHkonUr1ky91VkDpsBb7QX+/vkvGSxR/S8OYc=;
        b=ESloOkBM5BE+JJcuJwljBzUmpKAPKvB3XA24P1bv4hIIlIXbgsFDMNH6+jtKxNCDH1
         DIeoTvoER8JY2EuaMCb2xr6z84n8rI3KEdfEYLNle9qyjDgRqxegh6T2Bp949MEco7jF
         rKZU4CQNTyyDW72pWz/eIucYDJHlKl5iBlqMLxWT+kHATVEuJhhhGks66I042QvcwPnn
         nictZfN3AmHoVh2sUPH5+USRear8wKrV4W1feh5nDpYqHwewznl6XE3U8LXw7fBwcVEC
         AYU2RjBe0RLOsZIVrxILEQ6RvlSVqGh4b0lqs6Pl2YDsKhlAJJAb6Rrkgdl7dEVvnHxT
         VMhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752206; x=1797357006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDLnoqCHkonUr1ky91VkDpsBb7QX+/vkvGSxR/S8OYc=;
        b=wAAsC9NyQei+HGvcYbdev86MxTsRqTGQT+Pwo+sK1l1HQbxp7sxSILp4lfBg+5Y6ju
         55c0Cb+anbDgItXjMRNjk8d3jgFGC7HTTJAi449w9WSTd7Seg/dSH/DvMR8SjYbRXCul
         c4BKH8kmAQf9eVpJJdZ/HaqycjZQK5zuub7szITCmf0U9DCZv20fCo6Rs0nUAVn659dv
         G5UT2dlPvu84Zets7qBl8CHX0t/GN+2wrgbLdhGAn7z6O5q5W18eoxuYelc54tMqQzWG
         ka1t7Y7rpaNRgzTOcmujYqCIi27KahAvBmypgiNN8jWA+dCNSi2SN4oXJLCmPBiriEZg
         KzHQ==
X-Forwarded-Encrypted: i=1; AL+hErFEhTQr5OD3cNoxFMtMtJPRKGjCYbEgRh/lOjhaLTsoAox+0qK4hV4Iyb7T2jeSeaM1I2WxvhuuYkLAfWxtdnI=@vger.kernel.org
X-Gm-Message-State: APuU4Z99YQFSf2pvOzyCnPcpsPsBgiNpRndnQIiHxv0v+ydFzmim9xnp
	VPKsvG/3klwgnr6CXhPArAb/69/ipD2oCYeI+mwRzlQ0hToPDeBXlgFLXykH0h+2fpbupx8alV8
	ewp44SPYPKWq6H3crL5FrpfdW2rP/MD4Sx6QwwtQgnQ==
X-Gm-Gg: AZFdTZebhX8pHpRiJPVJuIAHjns2I2q5n19eFRjJy3wfAXHQMO6v2ifXqThybJve2wc
	Q6L4f/b81dd+6zjcdTGQJWLTf8S+7Nlr4tHFI+PNVNHmkSi8OE6FV0anK/rkgCuDX0B4KE4BSwY
	3naTIfxSo1EGGwq8Gi6/PBv3WLBh2Y9bT+iWF7JAwLxrSVr/rx/7qEnGLpoiEiLieYmUzWKvX5d
	5O3hj3Dj46CT9M0NHF3kEAkv+rgLYVYcDH0bXr5TZ7x80fXkfWfR7COEbcaVYNTrtxUrw75BlAm
	jB2X0HpigHYKKt955IuWPeuih1OmuAU8iPEOcnE/VsAkI0cGrbbunkgaJQxZsKcwIko9PojZVUk
	m9TBbA1axDXvEycqeJfAITh8lrS1+2QMWv52nNg==
X-Received: by 2002:a05:6808:30a8:b0:4e8:b729:3ebe with SMTP id
 5614622812f47-57f93d81349mr171470b6e.4.1796752206131; Tue, 08 Dec 2026
 09:50:06 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208102350.744321-1-tom.leiming@gmail.com> <20261208102350.744321-2-tom.leiming@gmail.com>
In-Reply-To: <20261208102350.744321-2-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 8 Dec 2026 09:49:54 -0800
X-Gm-Features: Aa3M54rCiyxTvz-zbp_utAWJ7XcFei48eZ42dn7434ripgRUVaSYlB3SiA48nw8
Message-ID: <CADUfDZoxqDV0XqyW3qjGuTU+n63gpq1Xq4XvnUoZQ13cM4Tr-w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:24=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> The block layer has supported logical block size bigger than PAGE_SIZE
> since commit 47dd67532303 ("block/bdev: lift block size restrictions to
> 64k"), but ublk still rejects logical_bs_shift > PAGE_SHIFT.
>
> Follow the block layer limit instead. BLK_MAX_BLOCK_SIZE is never less
> than PAGE_SIZE, so nothing accepted before is rejected now.
>
> 'max_sectors >=3D PAGE_SECTORS' no longer guarantees that one logical
> block fits in a request, so check that explicitly. Otherwise userspace
> can trigger the WARN_ON_ONCE() on max_hw_sectors in
> blk_validate_limits().
>
> Add read-only feature flag UBLK_F_LARGE_BLOCK_SIZE, always set by the
> driver, so that userspace can tell if the block layer limit is followed
> before setting parameters.
>
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> ---
>  drivers/block/ublk_drv.c      | 19 ++++++++++++++++---
>  include/uapi/linux/ublk_cmd.h | 10 ++++++++++
>  2 files changed, 26 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 642b2d14b599..f05023bad6c2 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -90,7 +90,8 @@
>                 | UBLK_F_BATCH_IO \
>                 | UBLK_F_NO_AUTO_PART_SCAN \
>                 | UBLK_F_SHMEM_ZC \
> -               | UBLK_F_IO_DESC_SIZE)
> +               | UBLK_F_IO_DESC_SIZE \
> +               | UBLK_F_LARGE_BLOCK_SIZE)
>
>  #define UBLK_F_ALL_RECOVERY_FLAGS (UBLK_F_USER_RECOVERY \
>                 | UBLK_F_USER_RECOVERY_REISSUE \
> @@ -962,7 +963,13 @@ static int ublk_validate_params(const struct ublk_de=
vice *ub)
>         if (ub->params.types & UBLK_PARAM_TYPE_BASIC) {
>                 const struct ublk_param_basic *p =3D &ub->params.basic;
>
> -               if (p->logical_bs_shift > PAGE_SHIFT || p->logical_bs_shi=
ft < 9)
> +               /*
> +                * The block layer supports logical block size bigger tha=
n
> +                * PAGE_SIZE, and BLK_MAX_BLOCK_SIZE is never less than
> +                * PAGE_SIZE.
> +                */
> +               if (p->logical_bs_shift > ilog2(BLK_MAX_BLOCK_SIZE) ||
> +                   p->logical_bs_shift < SECTOR_SHIFT)
>                         return -EINVAL;
>
>                 /*
> @@ -988,6 +995,11 @@ static int ublk_validate_params(const struct ublk_de=
vice *ub)
>                 if (p->max_sectors < PAGE_SECTORS)
>                         return -EINVAL;
>
> +               /* one logical block has to fit in single request */
> +               if (p->max_sectors <
> +                   (1U << (p->logical_bs_shift - SECTOR_SHIFT)))
> +                       return -EINVAL;

Can this replace the p->max_sectors < PAGE_SECTORS check above?
logical_bs_shift >=3D PAGE_SHIFT, so logical_bs_shift - SECTOR_SHIFT >=3D
PAGE_SECTORS, right?

> +
>                 if (ublk_dev_is_zoned(ub) && !is_power_of_2(p->chunk_sect=
ors))
>                         return -EINVAL;
>         } else
> @@ -4954,7 +4966,8 @@ static int ublk_ctrl_add_dev(const struct ublksrv_c=
trl_cmd *header)
>                 UBLK_F_URING_CMD_COMP_IN_TASK |
>                 UBLK_F_PER_IO_DAEMON |
>                 UBLK_F_BUF_REG_OFF_DAEMON |
> -               UBLK_F_SAFE_STOP_DEV;
> +               UBLK_F_SAFE_STOP_DEV |
> +               UBLK_F_LARGE_BLOCK_SIZE;
>
>         /* So far, UBLK_F_PER_IO_DAEMON won't be exposed for BATCH_IO */
>         if (ublk_dev_support_batch_io(ub))
> diff --git a/include/uapi/linux/ublk_cmd.h b/include/uapi/linux/ublk_cmd.=
h
> index 33b25dd13965..65095931c875 100644
> --- a/include/uapi/linux/ublk_cmd.h
> +++ b/include/uapi/linux/ublk_cmd.h
> @@ -420,6 +420,16 @@ struct ublk_shmem_buf_reg {
>  /* ublksrv_io_desc size is specified by ublksrv_ctrl_dev_info's io_desc_=
size */
>  #define UBLK_F_IO_DESC_SIZE (1ULL << 20)
>
> +/*
> + * Logical block size isn't limited by PAGE_SIZE any more, and the block
> + * layer limit is followed: up to 64K if the kernel is built with
> + * transparent hugepage, otherwise PAGE_SIZE.
> + *
> + * Read-only: always set by the driver, and what userspace passes in is
> + * ignored.
> + */
> +#define UBLK_F_LARGE_BLOCK_SIZE (1ULL << 21)

Wasn't there a plan to use this bit for UBLK_F_SUPPORT_RQ_AFFINITY?
https://lore.kernel.org/linux-block/20261028131829.45803-2-yoav@nvidia.com/
Not sure why that series never landed.

Best,
Caleb

> +
>  /* device state */
>  #define UBLK_S_DEV_DEAD        0
>  #define UBLK_S_DEV_LIVE        1
> --
> 2.56.1
>
