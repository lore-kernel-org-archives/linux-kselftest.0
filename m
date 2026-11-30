Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796000464;
	b=GUql7ZtRyOU211lRe5qRd3RD8OhWEQUciBDKjnjmYIhBQZGpYA4KJdwQ5s8P6HCP8l1R
	 S69VEfmHcTo6UxmNL5NhinUV4gM3FzFRH597h5M+wAHvzGp2dXFCAmmMD7CaXhqI1foiw
	 tsC9AJN4IYGcsNhPYI+7++ypm+uH9pj9G7WjxMTwyb/LiXurWqwBc4W+WELyNJ5B9t+yA
	 OoJokksCtGfezT64MockHZfvf43fH/4BfRKYf88wGlYwF1TUwUMnR7Qx1rqtYVocONq12
	 9iNB6RaYb/l4ozllBrEZZnTSua3RjrHv3i71uOSSPuPCtGC7SDQTuSc0rgxet66s3qA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3rNNQArHAhMlvWGskUy57/mM78v2SgfaU7dA8LK82t0=;
	b=NWRI4QgbvWyw0+B/TR4c2X2Jl6WRegQqtGsNYVXlJ14y6VkewJIzMjzUjJ8HAAdsGSRz
	 IQmey7dREj8zN9BOhSDc5hOlc4WzUeJQarR4GAfwo3nmgps296X2RrinofCsoripFm6jR
	 Jn2/p8oYO4PT4vRRYT1STBP7oEqzI4FZEFcaKoFapUF0o9DQ1lnT/Lp4aXbxHaFW6lv4J
	 CBY87koPslDK/JKIyFPcFDr9h5xu6lVuz6+9cfpmsEY1gnkN95bVYklNQEBGvWHYVSRgK
	 zERZNVXEEsPOriSA4hD6rMMIfI2S4Ze2QKWdlOrT0BL/EP13+BLCDlAOKXOpSSnqQ+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAvJ5FFv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE7C606A31C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 01:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE7C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAvJ5FFv
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c51373ae637so624193166b.3
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 17:01:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796000463; cv=none;
        d=google.com; s=arc-20260327;
        b=Aokn8qBvg/kr8OAJyva+6PfG8YJZYv+nWiCtbMFj+uIXNmXMUA+mcyzP5P0bu76pYD
         q+2iM9jViUyoATR2UbYQPP9knkoQT5AVwIeX4hhdv3ZjxQCQMamfvYMEZggZaF8PZPih
         r3RLaWvlocSZItjCIy9GrJ05BHkAQBwIh0509ITlwOLTYIB3Fp3QGCiyrsZtjn2TyPrz
         Kgey2mcqwj0Mn4TvPN4CjsSQ+1XRZESq4QrhJKZ46rq2Y2euNT36VLGssYX3ixw5DjYo
         0NAa/c2zt/jYw9Lx4aB+zotZ2tjfKJGSMpfzc9Loh+gOutbLEgZaULaQHbxDgqT0MCX+
         g4wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3rNNQArHAhMlvWGskUy57/mM78v2SgfaU7dA8LK82t0=;
        fh=RfbD6AWHXObmx8PGAEMDNzTgXI/RCmqq8P8bRJwdnW4=;
        b=eEQHdUCfk8zA3mgLAARpgs7SyD2vc21ie18CKtQgcmIm9ZHrrS+oZtIJ7Yiz/GY/uU
         kmEe2L4j+S4Val0Fqv33zEJNNxNF885wKgcst5fNyIx8ex2bQe/qydaQJUGCBAgYZdmu
         EUUcApN4R0e+6EKPyf8rnaXOl6lZFhyTVvcqkfDonHGpMYhVjwZKO3XpoDMp97qK2n3u
         xzWCi34DwaQbatuXgZEFdAl5F/eledARy0B75TxSZzYyonnMCMGXhF7IAO+HPGQVXJb7
         tAKKB+Zz5tBTnIufBCHePIm56Fm4V0N40ikpMVGVpv2ijFNknHsXKX6N6V4Mf9cmwkGg
         JSUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796000463; x=1796605263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3rNNQArHAhMlvWGskUy57/mM78v2SgfaU7dA8LK82t0=;
        b=qAvJ5FFvVDV1g07mtZYAWRFfsesltqnZ7cH2z1NxHITI7H7Wx/gUCLdLc+B4pPE2UZ
         XersvAsPEB58Et3c7OIpboH7Fnt7i2O5JIPvXijgHRY7S+cDkL9FPmXY55OfgVedNb7Z
         2gd95vpX0hibRkQD/OhJ/+qy8nzdexKcu2jWfXoM2iatmFIaat1n87mPcEo4VEkD7kio
         S8Y9fvA5b9+N/zyt3R3R+MUeo4M+nQ3xYf7vGOrX+Dy1aVCOKXm5T0t2/3ZFZeUUPONz
         hL0DY7Y4rKsTSMfFMPaJp3gRDvfY/IlKa5Vcw+Nj4zEd6ts/Uo763tJkKAF+84V4dn39
         IIyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796000463; x=1796605263;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3rNNQArHAhMlvWGskUy57/mM78v2SgfaU7dA8LK82t0=;
        b=rdHamucBtL90foYBj8SNek5Ev04sA7g7bI4O1M8W73WeU0fY1rea18WoU1Ch3dhK82
         P7/eYTXzoeVDbRWiBBAjkzAGdF/nvUHcFeQwqNrmimvPN72xKyel6Kr6myLCfldzXe6x
         /eVkCIpwYoXQh6Xb+sZ6saCfD5Dab1zDtKAaB52itKRA+KPh8sYVU94DCigwGhOS7oSC
         09Mey+7QMJjyJgh9NPllxXefpWeznNuOTi7/nO42Mts800AiCOMSHjgatuCikvYRgZWR
         TGfOhdf+K9TVtD65oxpt4Gy0ND1fHditXJpRqmVjceh/oeTibyWIIpvwrTx2OORK4/kH
         uVAg==
X-Forwarded-Encrypted: i=1; AL+hErH8ShkNtAsHOPYAAjjammzRXDRERkUHvmJjLaX1+Iy8O0gHrok7Go3ee/DkYAHhC6DAnAPahbLqnk+yDCLv3yw=@vger.kernel.org
X-Gm-Message-State: APuU4Z855PonxuCLCOxj8FgrelDCdNvGRwkp06h2zvd0T6/ZF4/TJZ5m
	ja+Wfa8e2wCGDoVWaBm5mNGWiTemwqKzT+p57J4hVCrk46UVK7Pa35Q6wTklw7vD0ltTG2U85+X
	ObaCiU3NFLcVfYVYDt4EOkLFBGCID4F0=
X-Gm-Gg: AZFdTZfHXY/YrhlhiA+bxHr/gyJXTftVq16s6gZS4btmxVbw9t9Ikzv8Qew2iVmjV7I
	42zrd2kBjU6FzYcEQmQ9IlroTTaJ7x+wGTpEm1+giqvGT2RgO9skHrAmZN4CJo4NBhK8B65Ypop
	4cPObbYHAxK292SXCTmfF0jcm4Etp+jhcecrr6UtxY9K13JfxUo8koiF0PKoesNYX0M5b7xEvHP
	PB/gM4rnylIoQBuiDvuwSnKOE0xk3eymfYtXRS+Fu3jk9vz+i4lk9ks7HdaCboKzT2VynsD7lTt
	HHvb8vkOWqqun3c3RsmJOrq1Q5n0bzrsjRupEs30qsoRmqfkZXjGuBjctO27AoFHreidaMw8lM3
	QGhP4V2zIUu7Sq6rNqRd1Fwa18iZ62oAqa7yV28q2UpfInV+JIJgo8+xy/bxEMzmoPJwmt1/dm7
	0SvWuSTzr+s85KOChpSBApP5LnGf7vex+Zk1czYBYdRJ6UzSGDnr5i2evjzU+DGzTmFjZ2Lzb9T
	2PTwyhjmhW8IHSA
X-Received: by 2002:a17:906:1689:b0:c33:ae8b:817d with SMTP id
 a640c23a62f3a-c513ab2a087mr2125116966b.46.1796000462710; Sun, 29 Nov 2026
 17:01:02 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130004241.4025907-1-dave.seddon.ca@gmail.com> <179599973917.3305.4944259343041683692@kernel.org>
In-Reply-To: <179599973917.3305.4944259343041683692@kernel.org>
From: dave seddon <dave.seddon.ca@gmail.com>
Date: Sun, 29 Nov 2026 17:00:51 -0800
X-Gm-Features: Aa3M54o2539OFWWkPrw8fx8gObVyHKYuj9f_pAfh3gClgff4cwxeKZ5EQ1zA4I4
Message-ID: <CANypexTwG28H6r9MLZ1r-HKEAHCR=ebDyfkwfRaNSfyQTLa8hA@mail.gmail.com>
Subject: Re: [PATCH net 0/3] net/sched: fix the add notification of matchall
 and cgroup
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Yotam Gigi <yotamg@mellanox.com>, 
	Thomas Graf <tgraf@suug.ch>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

G'day,

I discovered these by porting parts of tc to Go. I was running tc
commands in a namespace, capturing the netlink traffic with nlmon, and
comparing the output against my port, which highlighted that these
notifications were missing handles and options.

Thanks,
Dave

On Sun, Nov 29, 2026 at 4:49=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.



--=20
Regards,
Dave Seddon
+1 415 857 5102
