Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114437;
	b=tmeJCyCR7f5mNxP2Se10lIkpoAY0QfGnoATanfS+6l7iRIiY7DQlax6WrNybRd4lYAdX
	 u4N5oJiCCsXTnVLC9g4jgWcxtMosL0B3KM8ow4Zcc70mUpM9SLxQwxw3Dv/ACUuZatwzU
	 hJU/7PdDt3N+Fq3T1qLK+bIyysmMpgfD0WkqBSu2kVPb+jXkC3Wh/6QZbWQghSRWqnBQ7
	 v1z1+d6foOH7cD7lKvg50DFvB19o9XaJ34gZMvYgnDfrySu/omWlk8JqzvoEAGRvBnMGP
	 tK3khP4zX8pWTqMftRiD5cHDeKej1vt7ii6zgX0TeIr6930cPcnZTk1oe8iA7mhHe2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=85AAxqRtGcbpI3hay5TWrqOTfrRKODOiuurU6xMi5z8=;
	b=y21T4/pjg/+tIJzKJpD7tW24XNo0Pw1t9pTrLOiHmitpnYowfUcrrE5LZ95L+T5VSx9U
	 fOq3ZWWwyss69tdduRHNosEaZFvjxzfY3GvlUcZW5xOW+2kx5c0QyWgAx59Le+pMGc4pE
	 fGfib2cnL0kArx4yv3VIq6EJTnZuJvBtdgXIRDIWHaLMlRQbaxE/sFkDvoImm6viYkTIu
	 TAZhbUtWHp6kdgudqON+YM6xdQT71rR5BVqw6yT9vGk//OXUeIoHEG3rknFPA+7DeVptb
	 qdEbm1m2dH61BXYCU4QTKhWIRZvj9AcufGdddx4PGr9FrgCxFhei7ahjWV/BAmxA2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IliSngwD;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48425606A327
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 12:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48425606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IliSngwD
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce41378f809so2159095a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 04:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798114436; x=1798719236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=85AAxqRtGcbpI3hay5TWrqOTfrRKODOiuurU6xMi5z8=;
        b=IliSngwDyo1qkh53hr5MrLRNrch+ANdln293jEST54jWGcWvYxb2xhnAQ0iVxzTSGV
         zTQUG/AhUM1OXjn2Hnp5ehkSg/7GnIZsW5fD6ehG4AbMSkyLoDTukjnnU9ZZu7qw+6HQ
         g2Dfq7YIAy5cSZGQaOq5oWIIpCqDzU5eJ6DeS/eV14J5oiJNTnO6ZB+CNuWa6NbNef6v
         Al0ZBURMToS2DY6+QTOW1hPRhMN8rc5P8JoVo6GU0zPwxp5+YbwJYWf9p6b/aa9Me+NF
         MrfjoVIkT1FW4eqsu4F5s8LGe2qCVYNwl52FKLIUEknxR7AzcUE2379uSAJRA6Diusll
         +3tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798114436; x=1798719236;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85AAxqRtGcbpI3hay5TWrqOTfrRKODOiuurU6xMi5z8=;
        b=EghNVoNydEcOTYTteRrC0qCrmS7hw79adDva026kXWxm6raN6BImxzAvwf6VV5cTnK
         rTjCtXj/V6fTGg3TnJhQgo1XqXlL00cao7vPAZFD4hV6YfGP0NH0olGQJnOVUgTTo1N+
         XF5omsO6CQ9Gw1qch4wXjeXut8OF+Q2HIEzhXU0rpD8hce8BbQlgkYKcBgtLxRoOIjhl
         IAz1PlG7msiIs0D6k69E34BE3UcLKdAxgvJnzD1K4788L2y3CUbGFaXc59m7NiMon+Id
         BCpSOe9wfcOAjW85KYne/l7oxCyY+l/32oU6oEaow9B/V9jrV+0i9nJN4ojE2YZy7Qgk
         xIug==
X-Forwarded-Encrypted: i=1; AL+hErGIJv/FQqLdYPsMvcdJUO8GKEzevm5x5D8Z7kQU4J7sFESsv6fn/oa43QNjfIA4rOPk0aVJkLvgaNn7KFEXKtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkjEIu0fniSko0hft637c4TmbiuSfrEHCT7OJG33kZS+aq/UXY
	acwmN3ywwz9BS4j1VHh2linWzDdodL2K43seUPIip9XxUFQscMhpMOm9
X-Gm-Gg: AZFdTZcUlErIR313qLXDoWKIWdo3zFNL93GFwocnnaZf3aOtVfIDiEjqP2hd2C6klED
	mj26d3ZWRRpAesJQXbnUEVQ3ybWInSerjYRaLvkfBzPYViu4LzxDPiQELodE+GrmVnU2Us+TWeW
	qgEvAV6hIY+FC2a9xG8OZrza0n8A5RTWXBqwxe7YnfIdM4oAF3Ag1WMdBBcLzN7Pxhc2LqnA9WF
	1ZI14yZ/fQ26UiO0PIXGWz82JPS14bm8aiwNrr7v/sRlW4LMDkRWMb5xqr0iD/nRvlvGiWLc5+4
	pEVU2tUff+2N87sezRZWpHwBM3afZp9fif5LVauiYSbYoNEh246027DKSj/pu8+XYLILNknAeUa
	P3JOfQmTHYKWIvuY76AvY6fhMPRYYhDVqVI+kTipQaPEVMd9KEwflSdO/o8vM6D7DJvpiqyzzp0
	SIxBpScMtysYhCn1VWKuvn/cICfCJGxrksL9Ho06wFtT+ryI+V0u+a4e5Cig148UhQMsRcUeTnu
	7nnwtlmpGdtf3ZyAnBuC02TgRiUnEy14KLCJhPJIEX5dz8yIsJl+tbQXQFQW2tZwtfbQXIvl352
	sboWgD7aIn7VzrJlW6k8VHKnfS7cF6JhpSH6kP4Xz/RzYaNADJyazlCSu5YLsaSg1WRKcSG+IfA
	h8GeOeklJD5GV
X-Received: by 2002:a17:90b:48ce:b0:3bb:c239:70fb with SMTP id 98e67ed59e1d1-3bbc23972b7mr7622069a91.11.1798114436577;
        Thu, 24 Dec 2026 04:13:56 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe7c50692sm8869559a91.7.2026.12.24.04.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:13:56 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no digits
Date: Thu, 24 Dec 2026 17:43:51 +0530
Message-ID: <20261224121351.2748-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224110815.3d13a9fa@pumpkin>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com> <20261224110815.3d13a9fa@pumpkin>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 24 Dec 2026 11:08:15 +0000, David Laight wrote:
> Not this patch, but do all these strncmp() get inlined and reduced to
> simple comparisons?
> Otherwise the code might be better something like:
> 	if (nptr[0] == '0') {

With gcc -Os, which nolibc-test uses, they don't get inlined and three
strncmp() calls stay. gcc -O2 and clang do inline them. So your version
would be a bit smaller.

Danish
