Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131990;
	b=BwjKnb3JSeI9Ku88pGKuIWm7tJNiGKP6Hvjhj4Rc1JfVUk70+smWv7JliiAu8ujKptkF
	 L+ujLdZ0p8YnUSVM8oMpQ4tw+DK5sOcHB3ylcWGHkUjuh8hFnsFBm3gA+utT58MloAXk2
	 pSfN/2dU/Zrz7vbisFqViqZ5jMU2oEqKpw990CTN/mXk4/X4X0xGxw3g2amieGIlqr1Ob
	 OlFTrtVmoV/ZM1JvThyTOkiBc7KNERKv5QO9+JmWoX231EcJPCiALrDXcWqMa+TpeEgQV
	 erH6JjNp7cEkoBFraD0Q7C8Mji5fNmp8PHGvlhJvvitJbcUb+0MUxgY3CwdkunAWTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JRRgB7zfTIcWX7HCgC422yprlLfplEAeiJhhYKGDyps=;
	b=GUPo4cZmiKEOAy1n6oSnZykFtK38v0yrAFLjVczG/u49amoAGQ4LnlwbAlTS3PUeO9Xa
	 feGhOr599OWt3sX5CBmu1AXZvDrPhCQ2osp3QRU/fpfmZ5dVX0VvMr96/SskwtuPzb+be
	 vER9tsldEVop2PCUkG6bJJBHG52sg+XXH3Nxp2QecZ7ddcExPsxOk2MnT5lGFaWn7It/Y
	 GF9PXiDtBYvhYJ4TcyQP7TTdB+cqtQWqNY1VdH3yisalvFByWs2wzC+mrQ2tUEdlP0/il
	 nfUKODyyC4OqWGgvMegEvLK52o+De4SexPyZmC/2PUCm1sy7DN+Se07OMKy0SUG80Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woT7OPEG;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E709B606A329
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 13:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E709B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woT7OPEG
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdb9f760337so6292556a12.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 05:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796131989; x=1796736789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRRgB7zfTIcWX7HCgC422yprlLfplEAeiJhhYKGDyps=;
        b=woT7OPEG6KJAmmwThqOscpWZROHTyFDv5by9l/xi5J+ZjRgz/6eXaa59MQb+45Xx+G
         n2xYGtriD0iOQ/ZAlhD5dHvHAM02Ca0ppA6uTr+dpD6mJsX/Cr9znePLFwMOQqWQfeeO
         Q2mf4lFnzQsfu0xPtmaiV/6DIKp8ZapvsIZt1NIDBTocbC3ZBld7gwb62nwSshEoHYps
         iWvGMvRtE6SKwf7puekYzXvIJOgx1HxrJzwev+I4eQSGpY2Q/m2wYwzaSz6go0x3up9t
         OUjB2A7Esd0Nyt/SRMYVLuExWwt0bnmyJNSPD2enF8SW0r8O/HNPX6SOKUNBjK5n7u2U
         hTkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131989; x=1796736789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRRgB7zfTIcWX7HCgC422yprlLfplEAeiJhhYKGDyps=;
        b=qcE8glpwpLs2YZdUyWNPnpI+aGJThNUZWHD4ghkZeMNgIU3xFn8EhXKuKGblPTGIth
         f2rvwuoSD8SZ2hdqS3JhGOlFDGNpsYJ6q4wmmG+wo1iO9JMPbo6gC5vEYDxfhffGqXo3
         a1tx3nsrOil5ZsDtv7v7OP8paiPrRr93dRhLvAoSAzS/zxjFj7zK4odtFNL+ByuIn2Be
         5cZ/IE+QF8uOVOldNH1DsnT8wJtFt1FOe9fSms02vamUGRLfJ7Ta7NgRUK6Mi9ZMke1P
         9/e9q68klYdXAcg1+FM1HpM5kFjkkuugaCBD70EH6950hLEEs7IJqNw9fy8H/LTFEkbe
         DcsA==
X-Forwarded-Encrypted: i=1; AL+hErEOjBudb1Bq/E0JpdjGPFfnx1+atOzWU8P9FA41OY/KpYzVz/gPi9jj57OBCJIlicEUo6TpZk+A9Dxlqgw0qww=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EnC0i4XoQ5NtVrtE9IYLhsrBuy9Dllzexo3rePjGsd9oWvbVn
	6s/rqseS7vsH4VvFKMcEcDod2pKiLaMWWg6Bdb6/bHmBwuW1mO8F/kXZ
X-Gm-Gg: AZFdTZe5jH2uXVTMjz5W0rkLRp+Lnf5gnmdsaDMeTGXa7WpKaFUTmZY0t4/IfSNDKti
	Z+0EQCSfK7ns7jiB+C+2AvmOToCjHv7SwiMp7u47Aps4lOa5fag4SvyXnaVeM+8bTQtl/HLOZN+
	bCEanQYBBknbW3qlUIp4qvuUY2Bl1cxMSkohsResSF7SR07ApEKzM6yTFVPBshcUuB2lTC5v0mU
	5/6khEXuxymy9o3d73WpPG24D5pN7YMtW7UAhaST7xs3GdTp4DPQ0y717fbMR7hikymivx9jd5I
	arNKI73EOBURnC4FVtqbMHcOoOYoXAEVP/Ia+CVoGslqiqehmpCHFtEujldJ5yjkj/ZE+cM2Y95
	ZLyV+TrHVbA62cKcG7ln+QCJvO++twJS/FeEIF3mNJ1WNgFLxHhE0j82/yT9t8jZyFIhTFB3Im9
	hf/wHLLhu1xcmiXH3Bch1QNAlZ71zx7SsE56Ia+hGbouh3h+7KiT0Zfmb9Hx6xel6q0MwhyOAs+
	T+iQRgWHatL4M8CGH2e+pJ3WPojZ7uMDV9Zm0pd4cxjAYMrf3un0UiAfgg+Oq/pDQW6H6yU7a2L
	H9c80PDbunrYCdAWRC8RgW+vIKOPlqV9kQm2cw==
X-Received: by 2002:a17:90a:d607:b0:3b3:bcc2:6f8a with SMTP id 98e67ed59e1d1-3b41c96129amr22845754a91.35.1796131988969;
        Tue, 01 Dec 2026 05:33:08 -0800 (PST)
Received: from localhost.localdomain ([211.76.56.82])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm38952879a91.17.2026.12.01.05.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:33:08 -0800 (PST)
From: Richard Li <r7568436@gmail.com>
To: devnull+git.younes.io@kernel.org
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	aliceryhl@google.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	brendan.higgins@linux.dev,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	david@davidgow.net,
	gary@garyguo.net,
	git@younes.io,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	lossin@kernel.org,
	ojeda@kernel.org,
	raemoar63@gmail.com,
	rust-for-linux@vger.kernel.org,
	skhan@linuxfoundation.org,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev
Subject: Re: [PATCH v2] rust: doctest: fix line numbers after crate-level attributes
Date: Tue,  1 Dec 2026 21:32:51 +0800
Message-ID: <20261201133251.4088946-1-r7568436@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261107-rust-doctest-line-fix-v2-1-a66528f0a7c3@younes.io>
References: <20261107-rust-doctest-line-fix-v2-1-a66528f0a7c3@younes.io>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

This is my first Tested-by contribution to Rust for Linux. I reproduced the issue and verified the fix on x86_64 using QEMU/KVM. Regression testing also passed with all 363 Rust doctests.

Tested-by: Richard Li <r7568436@gmail.com>

Thanks,
Richard Li
