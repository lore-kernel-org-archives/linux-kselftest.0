Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513001;
	b=HuI30BWH29qqnPO4adFYGeADAW5Ol6astXSt8faNQVprzBUo2Dh0rBTiEi9oBPqFs3OO
	 9DEYHNoHLly4nOwy9a98BEOISSCTLJWBXrDnICBy/WsiB+VY5xZnYAWuhs2HOE/dDIt4Y
	 QYzDRIDzvJ7UiWJsxBQyl+fRL2LXFZCuhL7dCvQTbPdiJYXZjjCTPSMs9Vuc4llywpYuQ
	 DXTpWJpBfFaPNKl1EAub3ZYIZK5+Mwl/cWDxVm6bRVwvrNfPKrc1wMYRN4lccCvJx9LM9
	 8xwf2oVJo/pfySaIRUOjicgp8mslkkQTSF3UWaG0Fqy7KBp1Jqdi2NfiIztK72K14Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k0smSDzzE3ykdv69ODvD2Ct9iShzTuBnUB1b+Go0Ejg=;
	b=xxH+1pNHWqf6a+Hkl8zpyRM9C8IfvlMEHB2JUneORIvRov84d+CK0cqw21rXvGQv7EJp
	 acEfwrUZ/mU7Oor0UbmTpohOIcAw+GIyAYtRuUE76tvk2vok4FSY6iPejBbAuCvc5/gUm
	 AsxFZrlsWT+js+vKnaIjCaEYdvv/KXkDd6AgGpQfw9ycQ5q5ssRHYvBP5I2zWjfaRN3p7
	 bjwRoyvh2jBhyIVu5B0gdi3agdcNa1JD7U1P+F2Idi1nTy7W5JTsbVJ6MNDhtvePjbHY7
	 58A4ohXX+6gEhyqBrseU+CxcPP1Z2zxjQwqB1pMsnR3HWMnOqcPiiw2uO+zrOUofo6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/5pM/oj";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4376A606A682
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 02:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4376A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/5pM/oj
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so29926805ad.1
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 18:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513001; x=1799117801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0smSDzzE3ykdv69ODvD2Ct9iShzTuBnUB1b+Go0Ejg=;
        b=N/5pM/ojuBjF/EJuGhGq8GzFC1ZaEhq/uV5znlEAh94cyF0Vh4p7AEJ0MDu1RU2Ywc
         t0VjIxAooniOF1Cz2fujiyHLulBAHvkH2akIr9KUolyVb5GvleuuAYbCfsGES6lZ8Qdd
         pWz33PaQSFANtl4Ch9KTbyq5dRBV8yTirvGdtultzCTfBfrQPNuVpxIyxV0LwsX9rRth
         CbAXo7E99JkKKyoSsXrsfSWIf3gRqi9GOe16/WjFLW9O6SFVzDZvVyIxJin9FPAndCgh
         9HIWoVzpHO8vM208jN+SVm+CC3J9MYeDs3VP35prCReeJNVQg8daFg/NZiBFTM0UcSbI
         UZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513001; x=1799117801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0smSDzzE3ykdv69ODvD2Ct9iShzTuBnUB1b+Go0Ejg=;
        b=bHnBs38N51qFR3CfcUxLhQpQUxVFtpPxIbk9MWQVoH9TVEmqHyr+jDseuWwvmqLNs4
         mMQilM9FYPZAlss5zldebet8bB9OFIGcg8GSbK98cmluDd+0lbDDZffBCRDkGHYuwr7d
         J7ojtDbgh1rlRlCZtOuBtrvpWMFiX4oxEzPbggcGMgEHJGDim8GQvf54pTV/rlou3HiT
         Nj/ZXVEe95GyWRiOjePunxFaxGGV9W7cKEC+ZeDCZkEywnkR0DLv5ytRQOwBXWC0751Q
         9N3CMvCnvdIv0y+OOsWiZTnSr0gaTkv9tDq90/zCI8AeWBEmu6xp2HHPuXgW9wsZDpSr
         LSHg==
X-Forwarded-Encrypted: i=1; AL+hErE49Hzm2AxGe3MI9bOfU4O+ZY0OlzNUbJoeNlmYhmfhnjzXwJQqNBSe7y13F1OIKWTI1cGWnaOpH/tQ8xdXe1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIl+mekxVKQ9AONr5o4JQL06QUZALYdXXBfDU1ULGKEmHbsb1M
	sJVE1v0GVQBTDPJ7yltw37BolrhHouIo4r5ofMG6b2xrozIFNb9VVQkE
X-Gm-Gg: AZFdTZd7HDtqBA5rUk22dbnspMQMBB1cRpJaZOqImcRRQAdTtuI6D/tbgQkPGpU/RIU
	JaPjziFvsgYregBxkazikkQQKkrItynq6zXFkhJQH/FVPD/eEfVIHP9PhTZDeccWudceNIWYQGV
	ZO/VChw9/o9xqkdzmUe4fOOR6p+xSz0AfF/f5zz/ZVK5D0PT+5DfurNDo63yXNBJa8lYXfWp0qP
	9DWkhshrj4JLMGA+SO4rgtqWuMBPFT8xNmChc/LG+q3/bZnNwqu9M9Kiwd5/HXm+Mzdn3G9H4FC
	pW9/01uXWeJFBSKjWYbu3No8qiGBCOBxoYObu+pELzS+SC9xbELhjGLkRAzcZTEOGtYOQSDGgHy
	QGsX1DWexfuCgy9ZFOkVKW1iuSfct1zjF6TjhU+gRHwc4THNR9zu00cj/SZFkT8U2NUcb32Opcf
	m3/MDh9nAimnrH3WI8/w86upmm0z0Ekq2xqbPe6M8we0dSvE5EUww6qdJd3miGJUW2IPvJweT/v
	gMGpFwjWdNZwv3o2iErL7CTjOT5mkkbhDZwLIHLL59ajdmrnDTR9ERXzdTfDxdLmKC0NDjs2MwW
	Q1M0NTMi/qEaY8VQxe76ogqQe2WquSaqc0f81gsD9PFHVVEjKxya0a0xc37l5GPzN3VeL/w67EB
	QFckm4sCv22cOdd66AbeK4ufpPwCiDWcLUw==
X-Received: by 2002:a17:903:b4e:b0:2e9:6333:fba8 with SMTP id d9443c01a7336-2f772151cb0mr126437215ad.16.1798513000336;
        Mon, 28 Dec 2026 18:56:40 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([223.119.20.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52d22fsm190317365ad.75.2026.12.28.18.56.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 18:56:39 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: kuba@kernel.org
Cc: wangliang.w@bytedance.com,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	idosch@nvidia.com
Subject: Re: [PATCH net] selftests: net: expand VXLAN snoop migration coverage
Date: Tue, 29 Dec 2026 10:56:26 +0800
Message-ID: <20261229025626.57310-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228140224.7649fe99@kernel.org>
References: <20261224092049.38758-1-wangliang.w@bytedance.com> <20261224100221.57222-1-ilskdw@gmail.com> <20261228140224.7649fe99@kernel.org>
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

> Why do you say "if v9 needs another version".
> You have sent pw-bot: cr, yourself, marking this as not really
> to be applied. v9 is not going to be applied (or reviewed any further).

Sorry for the confusion. I wrote that on 24 Dec, before the Sashiko
review of v9 came in. I sent the pw-bot: cr on 27 Dec, because that
review found things to fix.

There will be a v10 with those fixes and with Wang Liang's patch as
patch 3. It is ready, and I am only waiting for their OK on my edits to
that patch.
