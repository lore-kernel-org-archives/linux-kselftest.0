Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271698;
	b=V/dssLlky+RFsNUFtuY0Tbh8Ux3WuQuVJDPhwjTJIlxYr2lNZulpAL3Hm7r1bs78Ei4w
	 otvnsEsF3WcKVH2W4tvbMkSS3nRXA5NJBciGgtIalTj9Ly1W8MpZABdHsi0Z1fkJ1Pg4T
	 3O5AViyrNWYf2h+RbhycTwywiRH9ZQIcQEnvDRermAB/wIjvS/q54KxfwedGpiVPCc+v7
	 rCIFgEmgAVp7v6iAkqsu7NLLjzhC/P29H9FTP1vcDiv8Mqt2On6fJBc9wOKZnZ7NuIwC4
	 bW+NzGqgKJuPosGD93cl4ejWSyUmUbUMJGa4/7SnwCCujzD77gjYbAWl9Z5sa27DKBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cKNO1DuhcKbNRQo55onoUK2KnZTIsnrzsayrp2egDes=;
	b=mswL3QjWbmtoq6/a5KedWo0BLmW0Sx1N+Yq55RiOh6K+1J1sEjMYPf6xgVs0gG7yGAFr
	 WTyzJ3V8dffiMYhtgF49tajIcUT3jIha9yRsaAKl/9a/6PRM+0Ql2w6JquFT6+n8akmfa
	 ZqnvcENyPhRdhCamUdYLfxZUOJrlmp1SLX3qw6h/6XgkW/MZqSIfWP054amj/Z28eN6B+
	 AVEPaY2gzBDBl8Tm4PKmLsu72RJ5feD6+HmGTgSo9qbH8TpF9KaQneYzShLVWLDwMvxhZ
	 mtn4wb24nPWNXt8nSXAumzQlMftvMW1A1rJu7kAn87I0Wkrxzh8zkxTcfZTQYUgnw6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X5WihOns;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DAE606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 07:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X5WihOns
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so35629935e9.3
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 23:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271696; x=1798876496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKNO1DuhcKbNRQo55onoUK2KnZTIsnrzsayrp2egDes=;
        b=X5WihOnsAznDs6e5/bKy8G00vcLpdC6zCNGHgZRGQ5SBHXSh3u0B+lAUkmCy6TOYbl
         LXj5AwMKDmLjvW5ziVHeFJVqMxN8o+43V35ly5NXzxpNeXD9QywitAp+e/J2wIfkSpbt
         PyphnKKZZgR57Cg9vp2/0QYfP3yTGoPlzSc9zLnEHUgQn20g6hrF53YEHSOYmEMHWcXo
         PrFTV6mKGKxQm2XZvs3mV+c0aE9SaQJ7x+8u8s8/JPr4Vzx+PNsrKzuTed53gg1HUbhq
         jvGrBlqKecxzz7hs/jH5vNJ9gbvEYORcKVb0ujaINAofbU9tPd7ufYu307pK5EpXB6IU
         2iRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271696; x=1798876496;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKNO1DuhcKbNRQo55onoUK2KnZTIsnrzsayrp2egDes=;
        b=LRN30cDNtA57fEIMmtpIZMyOWK2Ry+yFxzQ2Pxv2E130rsEGO8GnbAESFkJwV9Q8BI
         kikjzsPlIRCLYEC9SIlxnHFdByhOn5tXzMiC9Um28DQAPvoiK+Qi7z7BBCb5qTWaGMhc
         Js0I1cT4XQinbB8lx6Zm1LgiPX2Hu0DiBdNGKzUMtGgoBvXpOmI4z9bNu69nc7Yj3+0M
         nTVy+ZtYQfoPWuF+uLzI/f+4w1lbT3FQ36bufJgxcYMCMzT3QITsrbA71Lp65P8aNp8D
         Rh5cf/iPDoEf4MgXiUIuDRezJ/iUwqPk1qxGuvdW+mH5WWNGVrNmEyh1J7rR3oQfA1Tm
         IxTw==
X-Forwarded-Encrypted: i=1; AL+hErH8OzSQZf9OxELKO4P8vSoKreCF/16nNBfd0GbnF8sgHfTSpvUNVdTR/UaiUTyTU7RTJ5EYtdD3mtWlDmIN+xU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqDzzaE6R68GgLqJoPw2qzfvr6WnHT/F1/SLc8QK4Wmt786zvc
	Lhkhd/7l0w+vBRKCv1+s4nf/KdmPefPtoFLP0DSmHq7IGgjWQp1JD1zl
X-Gm-Gg: AZFdTZccpPPf8jq7St5ltjlgoL81SQvcgzXF1Jamin5B35/CylOsLiDCmyyZDS9U62K
	frv9dSGA8sQsLd8aLHdMJJUhoToOHwkjS2dsha5r+v27XCwDMWvCvZ7bvO79T+Vs0QfjCzj/yez
	+8QqxOKAIqiPKzD/UwfcVWEXdz9Dvjt2x/pubwjGcc0Lzfg2/dcbDDu5nOK90ysx+Qp7gM5wG1/
	wI2r219X6rdhCS44uQZyRHO+qeEOjQIiyRW99En7i1OcCIXwsyzbMcKqa7KtOwq422WZLpC6Dvx
	d8Mz7Ze7P+hcM2svzkpJPI2YVHzRgkK2sSdFHIBABMYZ7aEFfdmui9KLJVgaxtxQxz7iDCK1E1U
	y1aZjr1ga6G75LOBKA3reYW+dO9nNUke43GlEZijGuiyyisShj/DX++SxSdOu6qP19hSzYaL7/y
	XTOwYyg7O6dcHZDQQDIBm03Q3b/zSDAwl0AjH2a21oaDP2BpCejX0LkvmGD+EkJFO9J9Pge6bKM
	M1XNQRGMou68WXXbFqEpjYAKQp34Uf4vT3EN2nNayKCdQtzaccNLCMhDSyWFRjtfgm0iwNBEMBR
	61qTXOI39B+TE2uDhZp/C0v7kOvxaQ0XLi0lpj8dQlFeoNSnxjJId2zsZwXZ3t4QMoauIVawZPE
	dk9DHxxYh8iYSJ11IOr+LBQV+4bG/y9WpQR6DlzRDKELkN4bJH80GnmilPwj6FgC86HQLBKx1L5
	NkEo/U0h7pJFwtvlPW074Os3aqMZAdAA+wZyQ=
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr216540295e9.15.1798271696102;
        Fri, 25 Dec 2026 23:54:56 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm396521875e9.1.2026.12.25.23.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:54:55 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
	ntb@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] selftests: ntb: two fixes for ntb_test.sh
Date: Sat, 26 Dec 2026 10:54:44 +0300
Message-Id: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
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

Two small, independent fixes for the NTB selftest script, ntb_test.sh.

Patch 1 makes the MSI test wait for the interrupt it triggered, instead
of reading the count once and failing when the interrupt is a little
late.

Patch 2 fixes a typo in the check for -C. Because of it the exit trap
was never installed, and after a failure the module in use stayed
loaded.

The series is meant for Jon's NTB tree. It is based on ntb-next and
applies without any other series, but see [2] below for the merge order.

Tested only on a virtual NTB device in QEMU (qemu-ntb [3], both ends in
one guest, Linux 7.3.6), not on real hardware. The script file is the
same in 7.3.6 and in ntb-next. The -r option (remote host over ssh) was
not tested.

Two ntb_tool fixes that are already on the list matter for testing this:

 - Without "ntb: ntb_tool: accept hexadecimal addresses in peer_mw_trans
   again" [1] the script stops with an error in its first memory window
   test. The full runs (-p 20 -d) were done with [1] applied to
   ntb_tool, and passed.

 - Without "ntb: ntb_tool: fix use-after-free of memory window debugfs
   files on remove" [2] removing ntb_tool after such a failure oopses.
   Today that happens at the start of the next run; with patch 2 it
   happens when the failing run exits. With [2] applied, the failing run
   removes the module cleanly.

It would be best to have [2] in the tree before patch 2.

[1] https://lore.kernel.org/ntb/20261201161658.6286-1-kaynak.oguzhan0@gmail.com/
[2] https://lore.kernel.org/ntb/20261126031954.168544-1-kaynak.oguzhan0@gmail.com/
[3] https://github.com/oguzhankynk/qemu-ntb/tree/v1.3.0

AI (Claude) was used to write the patches and to write and run the tests.

Oguzhan KAYNAK (2):
  selftests: ntb: wait for the MSI before checking the count
  selftests: ntb: fix the check for -C so that the exit trap is set

 tools/testing/selftests/ntb/ntb_test.sh | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)


base-commit: 0aa2e6bc39f17e1199345aaf21278e3ea25e6036
-- 
2.34.1

