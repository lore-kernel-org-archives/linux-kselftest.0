Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851004;
	b=R8CiWaDfPQqLgqCtlyNvOBOPs6RndqpFAfZ2MSA1zhcJ9sL5ziUX5WbRG8OE1Ta95PhL
	 H8/O7ZNcZ5vZVrEb+5TEdadjquGNUueM2PGHGWxBKcHShL6Dq2EA6TfhpbhEx3aeNQNEY
	 X4oDqw1j+ASVmrOMKWZ3bqoOXq+1tpvGRDwr8GOzC6RSMYF6FPEEx7BXghG99FDlXNHbk
	 DL4aZX4P6MhNCK/Rhyj96TVeTD2nwIAp72XqkdQeen7nRwbSYnXH4wwXPPySoVKKoi72J
	 fFS6JQxCWxsy/WTZ6tOJalk7wvm27oyFqt+X+wSiCwCP1VnHuJ0kg712GqlzlRPD85Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uHQvL0T+daCWPwxPB5ohAE5ABbYjKFsICXJ4t3BBgmA=;
	b=NmwTjOUE8wsn8uQ6Mar2nFYtjviIXnJ7I8tbBKEpZk3imfursNfe2m4BERJlro0Xt02B
	 90jTeLi6MarTIBYaZ63us8Swt5sYaj2EDCOCo2m65QhMjakm2jZn8JCMunPQV1GOdeldI
	 9xyOin5BrDR8XmNcI41/pl5TVW2G9C6TkEAG7N8qR2mbRo2o6t2OlYCUSAI2nadvLAvn1
	 BWAFYWp5GDE9Ib3YtUv5iVr4HtGLQlckNQNZIKvykolmGPaYSZ5LyuB+juxrOJPmrcJdt
	 QqCoBCs3MkqY91iJ0Io9IpcB+Bu6T3oVJphHAVo8taCVnu12sSQSNWj2EkJOnsE4m5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=HgS8qDFj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB11B606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 21:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB11B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=HgS8qDFj
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86156081432so415117a34.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 13:16:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851002; cv=none;
        d=google.com; s=arc-20260327;
        b=mPI9MoRYtd8+/hvt57oCDTnV7M5O0KQUMncXC2A4USU451oCp+c6Qu5l55NRHxBrYs
         cwq7d/5JrlC96tHURrR0rpc7YZpVB3GtgoC0wOgrtbFriXeI57VLUVuC6TXY+Ts/+ZAY
         agDXLYMFdEE9oZ8hIZL/UdTQnVEKPDrOzzXs8BVb9cjaWAiA/piO2UC8MR/gT5Jyd1PR
         DHAbOnstHji/hjdCa8fKgj+LDQAKrg/ZBezDVBtjNoMLsB0W5xi8SuBdc/NEvfPrO8xb
         JdftEZv4/fyCgLvM0b5lQsy9o4380uxWdEdhJ3VD3DtGv7OG2nXBxuANqS8pgEBoyYJz
         ym5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uHQvL0T+daCWPwxPB5ohAE5ABbYjKFsICXJ4t3BBgmA=;
        fh=Ggkiy/3ii/fUaVJf1ZWf0QEFUCYA7672RP6dhXvoDiI=;
        b=Yc/MxdAfY4CNvQPhNsScPr5idStwx8Kb391ML1YyjYIsFLzcAKmrZ/jOZ8lNmqEL77
         zjpMvtYXkNejxprEZKXlnk8y7uO79NSurV8kfC43b/pt+uRbsARlKD9XROKUh87IgNXc
         pGJ7FkrzKYmT4wImN4rWPnsDRjCwaJIDdn5EhFTjOzHnTncKL6Syi4mW1r4AXvGEaQFb
         9/qklurEZVUs69lLG7jfTaHaaDhtISxK/uk6d3jdjKL64yPWRXfN7x7H/WhVaZ5OMoFj
         0bnt36Hi3H2CH5GeLSGKKkxkbvZnoDkoROnjKV1I1AaLFWfFI1eJXkc6/CTifjx2DGCi
         NjvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796851002; x=1797455802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uHQvL0T+daCWPwxPB5ohAE5ABbYjKFsICXJ4t3BBgmA=;
        b=HgS8qDFjRCJenXuZJq+gdX7dRa5HGudHpRF7pzpia1Am+jBa+eJ6r782l/A9rHJi7I
         WRUwIkYjzmw4URBzKIkk3vUc0Tj6B6m8ERcROtvEv9BugQXxpjyZ0qOW+La8dsiSdNnf
         8ABROfOnJPsbsffygiigxoJ/bB53VC6eWd6lc/qFuWUlMk49erdAlMkInHJosBBmdeke
         kKlwsN8X24rvGYskRkrtyxYT5/8VLFYsDvBDLxTA2NgIXM5OdeupSt7iye+zcFONY6pM
         YVfoDOGbb/wysZr+VnMnan/iuvOhkHMY8Wx5r4BbrxMY1FJRMYRrp6+SxtL5e+ei6QOr
         4eIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851002; x=1797455802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uHQvL0T+daCWPwxPB5ohAE5ABbYjKFsICXJ4t3BBgmA=;
        b=rtRMa2l1xnMmYTxxzC4oEDnDtFs6cuhIO0tIl+g4Cbrk73jn2ouJCX8y137wspieMq
         ScMFVUiDmQkKSY6l2Jke2Us2iDWR361FcXpqum/8DWoibAPj3Nliho4cDjW/5veo53te
         b1yB3cIQnHjNKz+TuHwJEWSgC/yeTjAjXl8Jz4G3DeMEtSkVZkdx3KGAEtijC2xwM7yu
         MqZN353LAaVa1uNijnldbKXA7PiL1nmybD7+OyorVvGxYNxlVS+j1IfkQ0hIX91tUBMj
         f8OZdYdJvT8p4YySltsL1nV0GhKXgVRh6vIcyhWUwgU25MCGjIj/uiS/ctQcKD+Z2E5f
         zvOQ==
X-Forwarded-Encrypted: i=1; AL+hErHgzqcWN/pKu1KrtOTmGPNJ1i4qNdgYfdWRFj5xSH6vW6xfJFhChM3RUi2rSFBiX2LTdCLQbwaot8yUb1Xif18=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYC8Sz1bcvnIT1FPB1SFtIcisxoiziuh60VvKs0xsJRoeRYjox
	Vv5CeAgRh6GrRDsJKtUi6wgjWSeXnIAfSG6PTs6es0OeE80jMWc18Y7rzmZAGrhQayRX9NL81oq
	7i6OlBgPOL04UbBjPwT2PmpWEHVHL0Xb0aXZCrEbJ7Q==
X-Gm-Gg: AZFdTZe7REFcyBWsBYVkjb7xpw5LqCBEL92+lgOEfPM2n0viVeYo85XTq7wX7g2gWqY
	ZAWorLH8TVzIE/qc/iflnJU6cRDXFEbvJiRp5FS6FQx0i9nJPsRzCl21JDcNmMHb22+4eJuNGRc
	fsMiRJiGPi8tdiNX0JjEajPkqtTRigE3cabCcURid4iDiP4Nzq5hcdrswL9ygg9MVfsW6n+6OhN
	tLCcvHBwNVzK9LGgjaa9GG11p9v5cvXlugDRTBju30lnl+IpTgRMrcIi4DgDMy2YM5JJ3Z5ntbE
	b00JJEmBhnlO22/+qIkoDEHscLRWm3Lh2NMnBW3dzUGrrStZaWenZmQ/0KBshT61ZQRocwiB6Yn
	Vq27ATnADSkxLHTZAWOxB3MKvwrB6qIj8D3IzPS3I6VjYO/JpYtwe2Uvw9g==
X-Received: by 2002:a05:687c:2384:20b0:4a6:fbc7:4d0d with SMTP id
 586e51a60fabf-4f62804a260mr2214680fac.4.1796851001477; Wed, 09 Dec 2026
 13:16:41 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209044821.1293652-1-tom.leiming@gmail.com> <20261209044821.1293652-4-tom.leiming@gmail.com>
In-Reply-To: <20261209044821.1293652-4-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Wed, 9 Dec 2026 13:16:30 -0800
X-Gm-Features: Aa3M54quFtI_dJzYxApYWqkApJJzLUZAPsWpTkVo3Yn0n1kFwKEW0HXfQ8o1xOM
Message-ID: <CADUfDZpqgGzSnZ9iHVjHUtZ_=L=c8Yxua-9JpWUgg5PTM2xxiQ@mail.gmail.com>
Subject: Re: [PATCH V2 3/4] ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Yoav Cohen <yoav@nvidia.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:48=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wro=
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

Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

> ---
>  drivers/block/ublk_drv.c      | 21 +++++++++++++++++----
>  include/uapi/linux/ublk_cmd.h | 10 ++++++++++
>  2 files changed, 27 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 2c592346bbad..38c057912af9 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -91,7 +91,8 @@
>                 | UBLK_F_NO_AUTO_PART_SCAN \
>                 | UBLK_F_SHMEM_ZC \
>                 | UBLK_F_IO_DESC_SIZE \
> -               | UBLK_F_SUPPORT_RQ_AFFINITY)
> +               | UBLK_F_SUPPORT_RQ_AFFINITY \
> +               | UBLK_F_LARGE_BLOCK_SIZE)
>
>  #define UBLK_F_ALL_RECOVERY_FLAGS (UBLK_F_USER_RECOVERY \
>                 | UBLK_F_USER_RECOVERY_REISSUE \
> @@ -969,7 +970,13 @@ static int ublk_validate_params(const struct ublk_de=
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
> @@ -992,7 +999,12 @@ static int ublk_validate_params(const struct ublk_de=
vice *ub)
>                 if (p->max_sectors > (ub->dev_info.max_io_buf_bytes >> 9)=
)
>                         return -EINVAL;
>
> -               if (p->max_sectors < PAGE_SECTORS)
> +               /*
> +                * One logical block has to fit in a single request, and =
the
> +                * block layer needs max_hw_sectors to cover one page at =
least.
> +                */
> +               if (p->max_sectors < max(PAGE_SECTORS,
> +                                        1U << (p->logical_bs_shift - SEC=
TOR_SHIFT)))
>                         return -EINVAL;
>
>                 if (ublk_dev_is_zoned(ub) && !is_power_of_2(p->chunk_sect=
ors))
> @@ -5043,7 +5055,8 @@ static int ublk_ctrl_add_dev(const struct ublksrv_c=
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
> index 47b5fba9519c..2d0430d3f998 100644
> --- a/include/uapi/linux/ublk_cmd.h
> +++ b/include/uapi/linux/ublk_cmd.h
> @@ -428,6 +428,16 @@ struct ublk_shmem_buf_reg {
>   */
>  #define UBLK_F_SUPPORT_RQ_AFFINITY (1ULL << 21)
>
> +/*
> + * Logical block size isn't limited by PAGE_SIZE any more, and the block
> + * layer limit is followed: up to 64K if the kernel is built with
> + * transparent hugepage, otherwise PAGE_SIZE.
> + *
> + * Read-only: always set by the driver, and what userspace passes in is
> + * ignored.
> + */
> +#define UBLK_F_LARGE_BLOCK_SIZE (1ULL << 22)
> +
>  /* device state */
>  #define UBLK_S_DEV_DEAD        0
>  #define UBLK_S_DEV_LIVE        1
> --
> 2.56.1
>
