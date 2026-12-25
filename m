Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195407;
	b=mp0PBChvUBxCCVLEtLL7ZE7UCoNIgfILyS/pCpSRGkOKp05zYWaval24bFwUMFkjsS8o
	 UPl4E4hVsXV233POtj7JOfxOzeq6Ry5I41r0v+GZpjHq+k2ZlB0CxCJkNMZaLJUoGaGdw
	 nnjRt3FFHsT11+jWahUsc20SMYNW846MgJq47oATN+XLFQZlUpeDpdfB2cSrcJ+UOpQDP
	 Wv3kA9BuiBQbpSX+o1fTf+fnOo+RLMHDBrvNF+Dw7BPMppm2U/2erDJy+gdeTugonFe/G
	 LleAhcN1OdRlnKyvB8msiiY0LeZDjY783WpIZni9YNviStufZ/3R3WcijhsdAqa06ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fm8kc9NT99D5+gddnLeb4EdelbqtUBXLA23f+P6+1eU=;
	b=zrO6VHt6zqm8lM5zmaenf8TVo8rK8JT9Ev9fMqmfCyLGG7Iq/uJQ+/AzKyuEuP8fZ8FW
	 +Czw7aOf5JB9YX12RVG3blJfDap9nVTPyGxHh8Wn7InYpIKbK+jS74YuGIEhqUNv4p5Jr
	 8MdZDn3pj5aa/YGNygJ/L9ysetXuxepAWVNsmUSpNSYKgHWdhYnh9HdGXtAKXHg+5OQgl
	 e97mWE1Q9wH4I0dQxqXJmTpC/0S7PYX0I0LN3fF5APvcEE2cSG9f2jndkfpxOSotxklFU
	 GQqV4sk/5OPoQmgKZt/AeXR1ms0mj16K78hHONY5hDrMunxwZcsbBaEFsmzhpdg1ccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD9j5xw7;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13559606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 10:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13559606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD9j5xw7
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso4684917a12.0
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 02:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195405; x=1798800205; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fm8kc9NT99D5+gddnLeb4EdelbqtUBXLA23f+P6+1eU=;
        b=oD9j5xw7sE5DJ+pN9/AyWOhZxWvk9h6PBqEWtZ2pMaaauCB+UiAE/gcEreraxnWzfv
         Cs7IcD4WtzlfueuTgxOUQdsStsgzZLS8PjCmhQON3dAmJmWJ8pseG/OG2VV0kaLGzbVH
         2vuT/T1A5pzf4ddb8gFkfzGvOzukprXhVRL2k4M+XO+T1LHY5XbQuNLl1MMSCvG3ZJKq
         HVRuf+20I2AwPTK7iUSMDSJHSl+yfqP/KoUqg07gJalZCKSsFN2FL/4xx5GZiLd8jtX8
         xtuRgB+iovaMSEKfuT8EhaIfGDugRbF6PyddB9XWvGV0X6ovxCAd+lWPCJcU7qRP9FsJ
         nImQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195405; x=1798800205;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fm8kc9NT99D5+gddnLeb4EdelbqtUBXLA23f+P6+1eU=;
        b=p0intrjQkiiF7I2F2TYKIsbXYoYOCIPLn1CjLJIx1y85Wb8QBE1JhvaPYzoe5HQjNn
         IS7S/ywT6MiVEauv/8OJD8giAAkf21+ormE9vMXBQ66iqfYoybbL7OBPIv2judbgT8wZ
         +sGOHivVDY9uu21eX/VsXHt0vmoE+EaQaAgaEnRPZIXsovjY1EKo8/q3WLCggqLdnNIW
         vNmtmo+EjGYey2dpwNSV2kIOlmEtPU18KU64EJUWOVYw0ZLsY1iX0uBBPwMGrDfKwRbQ
         70vSP8mDbP+oJARo2JKI67wpVCPrEAyOW3TgCWRbAjBOpd87cmoQ14iVicxRgBtzcl7n
         UYtw==
X-Gm-Message-State: AB4q+uHaLhvX1nkJCajbPK0QJN22kXXwCgMnQv30cNtHKUsa6PQav1hY
	KpQYwpAdO5eARlBQ9wcaKB+RnK9h1+v0zne1AKoQbPb/KCIvq45Zfog+
X-Gm-Gg: AZFdTZepr8qRTZvPi2qKVzBWYDejc6vH5e/ZVwehe+0udZcPg2s3yOSTOm57t2yovpV
	Oto8HC+GCewdsI/X64zwfeG5VHFiO3+OqM4jW/IVzRBRPnq9HIpnvUw/7ckhdI0Jd73BlpXDH+U
	1kRXNf8sV+POl/dm37qVBT5W5as2GMILQ5pXANLVIpj/J66dCqKI5wUvxjPIKNuWOaboWe/Jo09
	X+PHjdLcD96aVkOOJGEAvL2OdU2Sij1GseUyihWofACB6BbL6vS8M5U13R7RaO9ORvfiLbqheMU
	ChWcnQ1JOG9Ar2oUpdSC3+vJRinfeZvy7sar/VxefboQDziq42LPI31jIvISMn1GCEYseiMXaHB
	hjmQsKO5dTGbtaz4h3ad5Ui00ZQJt+K2yv++ILIBY3fNDYzlAytthlSIdjPr29w+DaFpIuY1kIH
	HNGNNFRrUsx3Ym7Mt86fzQik8Tnxi5t3/huXAHXYrjq+QNUVJO5CMZX1pg73dCz4y69NBa3GT1O
	g6BSPaAYvxZo5hPnqDDO4WcQSEW9uAcxMerJ/CTksPAepyQH9R/mV2HSpX8W3g0Pip1kN4cGODK
	Fyr+SAYb4b9P/0OskWc06g9+e5IZKU5GdPzzMMRTnTeps/L2vOCkyxE1dD6WVj7WIfXPz80loMD
	gGCWGP1lZrlZ7CZXCLE7kXgdqtUsr/az5
X-Received: by 2002:a05:6402:1cc5:b0:6c3:5923:1e7a with SMTP id 4fb4d7f45d1cf-6d2fff907f6mr6028812a12.29.1798195405125;
        Fri, 25 Dec 2026 02:43:25 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf86e05b8fsm5025269a12.0.2026.12.25.02.43.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:43:24 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Qijun Xie <xqjun0315@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-unionfs@vger.kernel.org, shuah@kernel.org, miklos@szeredi.hu
Subject: Re: [PATCH] selftests/ovl: test RWF_NOAPPEND on an O_APPEND file
Date: Fri, 25 Dec 2026 11:31:11 +0100
Message-ID: <7420ea16a0e34d7eb8c99aad348fa339@gmail.com>
In-Reply-To: <20261224122142.969434-1-xqjun0315@gmail.com>
References: <20261224122142.969434-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 24, 2026 at 1:21 PM Qijun Xie <xqjun0315@gmail.com> wrote:
>
> Before commit afa735786a89 ("backing-file: pass RWF_NOAPPEND to
> synchronous writes"), overlayfs could append data even though
> pwritev2() returned success. The synchronous write to the backing
> file lost RWF_NOAPPEND, so O_APPEND took effect again.
[...]

Applied.

Thanks,
Amir.
