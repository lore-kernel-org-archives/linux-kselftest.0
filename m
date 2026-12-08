Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711011;
	b=Q3UghXFH7PG18pDjaAEoHCoXbC8D7Rei93qHZFXUQVFV80xSqvcUrmZ/2te1TMuIxhJD
	 x3n42UDBKNZ8JExjDTsPNCVQzEhe5RyVV5Gh5uNaLsFgCu/QaDTu9ImBUVvR7PK/G1ykw
	 5PrbACPiZO2Wz0BXIaG5+4JBV0+PMc2AJ4hWorPAi89cyEibh1MyuaWQuTjPuILFMBogt
	 95oxRtHSGt+lijQ6e3C5dbDaZIeZ73qbpG4quvSv+b2oEWW9HhSvduJGcg0vRg8p1udFE
	 ahV0Vd88yD423jgLPkFBhZHn1CZ8O/8S9tg8Vj4soavB7Tt8buOPDFN2z4mUtMjGLLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=;
	b=q6+ueqqRNMy03qSIgYPMLmfX6U/E6n1NtB/jwgGln9mhPkiXK5Ng7FvCjxQdm8h3vgz7
	 NqCNpCGic4DBNRoqOCTyIPr6wmmwUsoGvOeRwlws78RqLysdD0wHslYRA3cLRH6696ljO
	 GvGvXpaAN/4/RhkqR8SXYPldNHTP4A1qzND8eSdpGpg7lm+xBQGMevAUK5AzOO6Rf19pa
	 YvpjiG/pfkZvSnka8/Pc38M01mW+bBkz5FncFuXwVTAG1wKaEDSreLRZnUGcw3rFQgs9T
	 5U32MCq2kwI5n96swOJV73h3HZwgnInC6enuNgowoP0rrcHC05gLWI8dufN7l55lIvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dDre5UXo;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED1D606A330
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 06:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED1D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dDre5UXo
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5981c4834so37260727b3.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 22:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711009; x=1797315809; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=;
        b=dDre5UXoc7kdjzWFO+DHHFLXQ/RHiXTN9geZOxlJFqiM4+IkaoWNNjgUokygZvB0wR
         +GMIp4KosFLm1i4qp8J4QdBSIIrzM35h64a7IYPrya/9jOpsS/UdTZCp0WQmKlVprReu
         XT05/CumtTRRSZwE4Nbb1tpvD2DOH6hiQCONw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711009; x=1797315809;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZWgJPp5aJmxlfMWQWP/T5aU89VLFfE4nxZ3Vp1pKkUU=;
        b=kET96k56rPCIfwbxlAxzwnx2XZTpc1G8DgP6nEmSNUz22pZ+wzoyPZKiW5U+yLtCaC
         Sm0X+loV8MXwMJf8u4Atf2j3jMuHz1bWPmkzSur9RhWDpOdh/qiEwq8rX018a66R2HX+
         KWksjXwlul/c2f/CQoVtvCzCuXqanLGEEgxP6HWRUfyzvAZloh4j1MP2oX72m1JmIY3p
         4MYSSfmQTc2ymIwlgNCxnmr3oJoRj7f/TxzWNNmqUth5sHZU3gn2oknmnS0F7ku8O1Ua
         KTmVzFy8luaE6IUVJVOG//4jNt4G+P6hRkwrTIrKp4OpyM9EO1pGPmSux1keqnjZAneE
         jptw==
X-Forwarded-Encrypted: i=1; AL+hErGF2pgYc+ZG4v3TFL6fnioqi+1VhZbr5tu6LfohkbnIsHYAQvUxGDU+oN1oqpDrS/6cZqE3i3eFtx/TLwK6sPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWNZACYgZeUhW8KinRpLnDWqD+Sq/BugHtlVDTgfa4YQOihZZ1
	SgsS8dsNeg+EQxUHThDZfHvLLWG8gZdtNnc2EGq2/Nfwfj884H6AkqpRXXPe51wU9Gw=
X-Gm-Gg: AZFdTZfRpT4BjGOxQ/tDIERKkCHdQCLWNuW1By+EF6bkA8Ohx8fPDMA4hjASoO8rftj
	z3qQXzoZBX9jZItw994GLZjrR5J5SxhnTeMtC8OJ2bRmRWZw2zsy04Nta6dM9IO3WlwS/Ew3RGc
	y09A+ap8OskosEzU5VluWYglxYEJJsCV3xdcj0YbJEvDwYpBx3n+45Jlebdf+x8HbTqxxmK9ctv
	rLwFYle6gEcDXGcxJfW0Tawq10W7DycDKDuXCU2Vn/JGd6l9YbjzS8HR0RxkfqFegO1QKMi9k73
	VxFlZ249FvNoVUeiQiFgUTJW+/vCtu3WS0nXYWTzklL8/8ZHLOmqve3FW1ljbr5vs3W40amdYW6
	8gpemeRWw+oGfaQAa6YZWCYSd8IJiz8+FhU+kDywZxzQBtXJ2WsS9kR+sjU4ozPbmn0fkVayuSu
	HS2EWkmdnDRP+5105vIpsPN2Tc0d2+BSJRLOhMxVbfSQ3Rx64x3sxq0gZe1ZQR47nBQrsJJQrlG
	L0l/1f+yhqD7s3gwsvW2IzeQcptc2LRVIz6o2C3DZi1T3spNFNGWhQpbDfzV8x2c86sn7EwC4Ub
	MbZMYG7zyh/i307biMwoM9NFykMfS/w7ForflHBhWws3Xe7hCpqlIP3K5LQhoP4405nKCdtY0q+
	j6q769I3JYVBl6ZOYZoyOP3d9Jn4/v9+H8sdGAoqpFBalUZ42RIIW7jCI+htDVCGkz9F/fjW0XO
	tKURPI9vUi9MGBT12Dcq7N/yoFIx0R4Fr5TqSagB8rzU8lb6sRKa0y+QXgj0lvAwKAfOCoiTXka
	KiUpOP6+S6lchLn3lOmswE=
X-Received: by 2002:a05:690c:6182:b0:8b4:dba5:f101 with SMTP id 00721157ae682-8b660d9a90amr60488027b3.52.1796711009508;
        Mon, 07 Dec 2026 22:23:29 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868dacsm56369057b3.8.2026.12.07.22.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:28 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:26 -0800
Message-ID: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] liveupdate: Check the ioctl number before reading the
	user size
To: Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>,
    pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

luo_ioctl() and luo_session_ioctl() read the size field from the
argument before they check that the command is one of theirs. So
another driver's command whose number falls inside their ioctl table
fails with EFAULT instead of ENOTTY when its argument is NULL, eg.
TCGETS on /dev/liveupdate.

Patch 1 checks the command before calling get_user(), as fwctl already
does. Patch 2 extends the unknown_ioctl_number selftest with these
cases.

Chris Down (2):
  liveupdate: Check the ioctl number before reading the user size
  selftests/liveupdate: Test ENOTTY for foreign ioctls with a NULL
    argument

 kernel/liveupdate/luo_core.c                    |  7 ++++---
 kernel/liveupdate/luo_session.c                 |  7 ++++---
 tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
 3 files changed, 24 insertions(+), 7 deletions(-)


base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
-- 
2.56.1

