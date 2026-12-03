Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307749;
	b=T4lShLiALAeC5SdK6rEi6WGf0iclh/4Oi+jsEJ+1uVDQl/ThicBRRVpJAQhJsVc+MX2h
	 6htPgiu5P4Cdr/J6wi3v73HRngTt12WNIdEMPEF+bxzK+u1EqxnBkgeol7M/KsXzkCv1S
	 WeWurm/hC08Vw+z5mtyvrX3oRBSh7SfpHa3UDBsRLMn5B2tpLQe+OQw8BBd00/XyxBTQb
	 P/emjhAYFSauqWO7mgY2+YfIyLPKgxIFC+z9LJbzN9xXHJeRnA62iijWW1yT+Y/vJe9Ts
	 XwYw08W1m2vlDwYzvVCnZc+4af6OlMWlxd66ympKqm/0rbADtCfakxt3DqE4EkRCSzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
	b=HwW8/Xhr3AJWclozp8dnZh3gu4NLswJBi3UeFaPTLqNTvX9gN52RvyA+vXmVL3IDvaNu
	 pYDP364gfaF1igdq/QGC7cYqMpEgnCkCMM75PYeu7Im5iTlSvrOBqbGu+/UwwMaeTni7Y
	 0OaZqFHDd0J/EH3Wqc2xH3oC2T8mbilAw9QqlPTIVMc8vkCWIamRl8SB2gzQlkF1rkpTR
	 bdW9WmYGZ2f/bjc7E11od8/8tqW+6W4ews1d5G+dQYt1eTpXfWa/WRi9yxwlplfgBhQ6z
	 H3P+ZujM62PvjeNxBZ+Ra1KqnsY9an2UiaVIoJMfYPEbRaAeAyjxFkAiaA0vRK/yJhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdYi5WMr;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB0E606A32F
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 14:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB0E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdYi5WMr
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so3057234a91.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 06:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307749; x=1796912549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
        b=KdYi5WMrHdujWmfs+sl+IsdtqXOU08/x5LsWrbq+UWjnFRM1E6221Q515Bvy0NfjXX
         yD/rJrQ/5ipzkgNGSxk6ykdlNgHFnan5IYKeEPo1xInzWcQWCg9ra10C/zDmnTCbrI7s
         DMjo3T7Q+dLxLmhsI4MWNDlp5iJkpEFsJAwQSVFXc6dog4CD4DQxjCen/vLnPcrcTqbG
         sOcgon2wYI2tk6sJJq0MM2HRJIceoJHOxys2hvqswzx/9BRtnG3R8pN4eBD3fON/+yjY
         6LG6A38sprJJ4i8hfP62fC7TnQhGK2LoF+h7FPq8Y6E35PNZ/nRo3wMuJ+O8DVokzeuM
         PLDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307749; x=1796912549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VqVDAmr54eQq1VGa+qP/4NWW3lrz0d1umXadG+5L378=;
        b=Kf4pvWyNNWYrpTdhsx0Fo/ddijYMPyrwbhNlvbOmUBM6nq0rvGK47nw3n70Os5yd5x
         tb0EORp5raWMWdYIjEzUQCqR4DJrsQDsDiAdBY1UtzCXL1VYjSt9DLJno3T+0vNS0fI5
         ZdGRjEUhUiO1dv+FzN7igY8d16f43GQf1yCXlcfmLAv9/a11A7sDSCj98agf99gHjpkr
         vQ04cudLCfhQmspamnAw4SaRX0YhJIAb628EbEGKBx2HMtRbtpvhp4lKMIf9zgQ8VCqS
         51nuzUTgELNg6Lkh7twXBGqLy0evD0ijyzKYwG+DwUBBYBtmj5uWAxT5akOzGU9H1qoK
         8DDw==
X-Forwarded-Encrypted: i=1; AL+hErF/CU9Noi3Zgu/SxT0YfuAsrIPqL2SnjikjbYj/G21KF6zux5EsMHTSwOwWf7tLN24qmJCvRpj2ppbocyOHVKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S4uqCpybBsPBAAoyEGNJekCdWlTZJKDs0Defz9Luwk1l9XpCo
	3mNrxK9/wv7EvtKr27J7qyqNzaTKgrFUkoRf45PifbnWaaF9QRjyzdg=
X-Gm-Gg: AZFdTZevDy9TkUMkm7Di4bLRKo16qm26TS1ejL8sjRmfHUqa0tpPZ7M3eQG1+dInsnX
	O0G1tQxCJaJJggyHtWO/yH4flldnzDEBEFLqfgxwfiE6XOr09MsdM53XQx+jvkWpb1RfMzkxHHT
	WHKu38XcNI1upgAH22lzzvqSDqlzCiE7H7l3uiadzBJXtU6HRH7fGvswSYXIvpUEZ+RGR+1IDQy
	Ux4Pxu8SPjLeZmlYlOUgp4DzsXlqTha2RO41BFchdzYz+1uHjz43P97xX66jo/gDoduHcscO5RZ
	y8pWbsXx0i29Yqu9iOWX2tzgU4/uLnX+vDLEgqXkpYzShZ+RWkNCexzlxYkrZUX/NX6T8zl+Dcy
	6hofeZYbQlqlSyH5/UhvyshN872bZG8ASE+iHlwz67tYHLFEEn7z+OgQ7ycZyZZ0xWlsR8225Z+
	5xI7zK+cK3XQbIM3hSEK4yBG2UCaXuPeD8j5yq++Whw5bEYU91A5mZGeexHccCO6INYHDZy/QKD
	23abqhJRv+NRxc0g3YAND2ldhERUzqbUiRUCkUkw/NYPSg7GxeQXf2R/xMZh4ghwWlD3Iwd2pzy
	xdAiofYPmGF6Cy7X7f077g==
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr42243987a91.56.1796307748691;
        Thu, 03 Dec 2026 06:22:28 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::243:a1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7649efbsm4598064a91.3.2026.12.03.06.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:22:28 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: Re: [PATCH net-next v4] selftests: net: add tests for the QRTR socket family
Date: Thu,  3 Dec 2026 19:51:39 +0530
Message-ID: <20261203142142.15883-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203122145.144381-1-muralikrishna2444b@gmail.com>
References: <20261203122145.144381-1-muralikrishna2444b@gmail.com>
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

v4 still gives the qrtr-tun test endpoint node id 5, which the AI
review of v3 pointed out can be a real remote processor's node on
Qualcomm boards:

https://lore.kernel.org/r/179630210271.3146.11727363632224442979@kernel.org

I'll send v5 with that fixed once the 24 hours are up.

pw-bot: cr
