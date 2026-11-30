Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077651;
	b=Als8LvzrroXq7ViDzME/gd8Oukr9tngFszstN4wvXJV6xfVqYlYGmH4Ol4NkEVTklMPV
	 Fei59vsbJozYClPiC+Ruik2EB5MHaPimWBrvUxjLZuS9ndQBjqRrcoM9EXT9S/NmSxE29
	 +6X20U63cCkwzBcN7mSUKZfl7Ow+siRbgTPUAzzFradMvXfqxDv/MgNIveOZbJKyyPUc3
	 1/6hETL8ZqaJd1n1/WD6/w7xuGq82pJMxu6iecn5ls7JfcBPGX8EEeBk9z9l6wl205Fd6
	 mQ2B075K8tJizKWNkCJOUONOUnCAg229g5Ahyu5q5DJkcoiWVJLzo8BqBoo7kYoQsRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077651;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=uf3U+fKjbVbQwP4SHG4cQYMWHu1hqct47ouC1875pXM=;
	b=aBiF/oH3dgm12dEfxYpAHbeHwMMu6mK9F4puWaw7EWMK6MJQkWR8Q9XI69QvgmXgfBFc
	 TbedaJGW16JHY4pNy7SvIK+rCidyI3WbWn1ez1L5002wEN2XsV0zWtcpxosinAg+n5azA
	 uH7NB/NdccmrkkQhFni0F/yfzv3avFIusbGFh9ox4LOLYdd693pAb5aObR82UGXl+1t+f
	 BLrO1MiFwxtxL6e7yW7DYU0Lq8apQNdad72DhxmfayC8BEx3RhADJvBV1a790DmjWpgXk
	 RACUSjzbv2jSdJ+y5NYgGt3QkkO8RclPo7LzTgctg/Ino5HChcf0jLfqKw1BcBUHl5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EcUZzxjQ;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A51F606A325
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 22:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A51F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EcUZzxjQ
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cde1479f76fso5828639a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 14:27:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077650; x=1796682450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uf3U+fKjbVbQwP4SHG4cQYMWHu1hqct47ouC1875pXM=;
        b=Hy0HVz3UsYYMrrSMOBklnuVvQ3d95GYDs38hIXIgxXKy4Ym+jsr8uj2nk0Jf1o0SZ5
         S5996KsRpep37S+T1JOZe6PYql+6ei5izsF7j67HL/c7EvmJW6Mw/qGVvO7sNhB4SEba
         sEQxOEKPdtEgcG/gq6UlzKGtjVXMfZLUGmEhmfYPZ/jUqh8WYSxQ7NThCv43bxZHRq9c
         XiPtmYfFXnSnzupblYE79toEwQzZ9iOLb5PYaY4tpqEZ6GJkEEY0Akesk6sQphAiEtHB
         fOwTCGzucFDFIxlky1NoBKvPGTz3irK9zz+Iw1kaOOYH1sdMnoiqBIj/NWa16JjI/P+T
         jUhw==
X-Forwarded-Encrypted: i=1; AL+hErEej/bOuyIC0fet+dyviA+Nof6mBgG1Ihk3U6Q4APOtlpuKu+uTxWtib8d5kPiK7ypy/KDJiehcj/Sb+O/O/8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Lli2IhTcf7rTRwcc+RPG6aZpO19mZUAcktYM3ud0tfVJYbguH
	TIdecPxZIAU/if9NqKI29bdbxpmaGEASb4XlDjIYm90j/kbXwEdNpOai5PquyKoOVvyF4x4z2Fr
	EuWhKV0jp39RymuaAWZ9UhBKbNSYa3jv0fI8WQnS1Go1ZtVjNoCxuUkzB8LUEwIDAMfg94WIoYM
	xl8lmhhUahZI02dhDU/0RrY6tInY62xe8cneRJwljnGzkWD1HTd/pXlCjXE4z7Tdlya8o7PaMCb
	iMC67SxMRIsvYA7HD2u4sky5Ijk
X-Gm-Gg: AZFdTZeQ/WJLHUxF8UCgt9uV5sipejJ7WkSU+E2H8PhhpJ7u3Y+4Rpq6bcN7vaTQpDA
	SjHbk8KkmteolhOa0yUqA+zgtjsYVeQYvhCl78Fyo6ipj6YlO86OUYwS9uuRCz/thTpj1Qcmx8Y
	Nq/YGK0EtTObY7byPXANX2TCf/CRuLgNb+30ioGsVnHLHZGJBt9brPNEJMBEcQGRIwnX/Vtgu4A
	rPCxK8EKN0AYpZ0vi3yhlsopieHq5lZ+t4QaXajOuz/HreANggFXFzTPhMkwX/VY9ztGn9XNBpk
	mhe/OuuHUNjbyYTnOhZDlS/g2QSlhNm0AJHHRg333plUzLlyHyPZmRxr/alJ6I34nrFk8tURoUG
	PMiM/ZOtZ1ofKqu7fw6JZZg2KMMvk9VcOUdf0R3bu9k6ySAEUp3enP9evLM5z/Y2ClnjrUlfa9O
	EH4nOaBTQX+4yMW4BvpK4mEHsJyBEwOZHe8hwXen6UpYo=
X-Received: by 2002:a17:90b:524c:b0:3b4:fd89:5f54 with SMTP id 98e67ed59e1d1-3b4fd896c87mr19046268a91.44.1796077649554;
        Mon, 30 Nov 2026 14:27:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ffc5026sm8084449a91.3.2026.11.30.14.27.29
        for <linux-kselftest@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:27:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92109408212so20935486d6.1
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 14:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796077648; x=1796682448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uf3U+fKjbVbQwP4SHG4cQYMWHu1hqct47ouC1875pXM=;
        b=EcUZzxjQXFuGTSSUqZZN67HKvRC8M2DvazH4wVoqmbYgjqLGEMd/c3E2PzBtorGQzx
         Iue3cRhTqV8WGX3upR6cClwceQfoXB1Y903uiIvSiQDYOTLQKD2iY827sL1p38IGKDR8
         +iDAcMVVmaGYOl2UQcixh03jLxITMS5Cptr8w=
X-Forwarded-Encrypted: i=1; AL+hErHtIEWmh27l9zE1Ytt7ZFHa9bh3Ba3DoMfReqU9djflg22637QoMDo6Y4u/wBUwI+tPOCErNHod/7eWSOiv5dM=@vger.kernel.org
X-Received: by 2002:a05:620a:701c:b0:949:a254:706a with SMTP id af79cd13be357-949ba96eae0mr6099515785a.14.1796077648142;
        Mon, 30 Nov 2026 14:27:28 -0800 (PST)
X-Received: by 2002:a05:620a:701c:b0:949:a254:706a with SMTP id af79cd13be357-949ba96eae0mr6099510985a.14.1796077647633;
        Mon, 30 Nov 2026 14:27:27 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213514d20esm308051906d6.23.2026.11.30.14.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:27:27 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Hideaki YOSHIFUJI <yoshfuji@linux-ipv6.org>,
	David Ahern <dsahern@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Angus Peng <angus.peng@broadcom.com>,
	Maoyi Xie <maoyi.xie@ntu.edu.sg>,
	linux-kernel@vger.kernel.org (open list),
	linux-kselftest@vger.kernel.org (open list:KERNEL SELFTEST FRAMEWORK),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH net-next 0/2] net: ipv6: add strict RFC 4861 6.3.6 default router selection
Date: Mon, 30 Nov 2026 14:26:29 -0800
Message-Id: <20261130222631.1786545-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch series adds support for strict RFC 4861 section 6.3.6 default
router selection along with a self test to exercise the newly added
sysctl knob.

Angus Peng (1):
  net: ipv6: add strict RFC 4861 6.3.6 default router selection

Florian Fainelli (1):
  selftests: net: add test for ipv6 strict_router_selection

 Documentation/networking/ip-sysctl.rst        |  29 +
 include/net/netns/ipv6.h                      |   1 +
 net/ipv6/route.c                              | 101 +++-
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/ipv6_strict_router_select.sh          | 507 ++++++++++++++++++
 5 files changed, 637 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/net/ipv6_strict_router_select.sh

-- 
2.34.1

