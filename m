Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836732;
	b=p6FCzrn0anVFUs68kWm0UuksskmySbofI4CZLKinuza2gkJ/1+GDzAORBzSdW1VB++dR
	 UYmG1JaImmMDO7sb2/KDK3Ug1HbhqQ9/yfxZCI/Df9iCy6pgH+cPstG4P8BUmRWJAyqNE
	 GG+/D7FBzd9OHX68jXz8SWF1vI0lbt1TxbbxvKYt3M/8ODU85wUjQe4KZL2FtwGHdTLpK
	 WCXgF9cvzh1Q9GDw/y5c18Fqmmji+Wez++WViC4NJy9Un4IHctaXquFT3QZ1SyKny4WuQ
	 3zn2GOp2yCtQZDaysVMaLNUbLwiLFcVagOEmHtY9AF9OOyR4SxIlxqJs/7F4bzclZRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836732;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=wjJ+vnzbbU7uEu8WaihIScdi2ervNZq2jDzaDuDUYek=;
	b=fYKlj/39MoLygklE3iW5d5BYxXnm6LkQzf9lQDFJKb8XnbOU2a2C4//+K0oEBwhUgiYO
	 tvhLN2kqhrQ2lu3LbILS59u4Ft9+qUnyzbMAVZRKAz4urQDfj4j8a18RIY0cnW4ATlTXb
	 /agQTdnn8F8u7wZPbrjoDECpf2TprmSIEATkgLb1JS94uOq5Ng5Ucp7dcfJRMZch0okny
	 JcHiQosBeoKGsU+FBlYCIoKnmLju82IZApKFgB2sOX7BILAmmf2B8kM7agKkWY5z04VPK
	 FdSLExYQyfnAyo06oOtR5YVtbj/GjSFRcGRLChbE+ZY02b7vQnhp3VXawfw+M0LTn4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=QplFyEKF;
	arc=none smtp.remote-ip=198.54.127.90
Received: from out-zbxj-a90.jellyfish.systems (out-zbxj-a90.jellyfish.systems [198.54.127.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FF6606A683
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 20:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96FF6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=QplFyEKF
Received: from tychen.cc (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k1GFt3B38z8sWP;
	Fri, 01 Jan 2027 20:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1798836724;
	bh=wjJ+vnzbbU7uEu8WaihIScdi2ervNZq2jDzaDuDUYek=;
	h=From:To:Cc:Subject:Date:From;
	b=QplFyEKF3m3uHrpZfSfy1TS+OU6yQjAPgSxtrx2+xabiltimkpCZUSPfUKWXxvkcT
	 e15u0Yw7sq6z2WvK9AayqkZZD2DPR74HJZkN8GA5+NKaLapAQIGyNQ6tY5lWWRmZSr
	 DLb5aIaxOTeIOM6yl5XExqyjY5OTHL6ea4/TCl3sSq2hLMR5V8i+zAMuXEJgvpBy1A
	 aB7K7bMVSzOZzfps7jYQivUaKh+HEpbf3/Ewq+xS6+Qu/QipRgoltl7p3+7FLNNUCF
	 xbp/7fSHfOltBCmrvlOy24uvXdNn9QkZAceY5eALSLi5W8suFFbdHtJ0TgNNG8mj5H
	 bZOBVdRkpNLNA==
From: Tianyi Chen <hi@tychen.cc>
To: Shuah Khan <shuah@kernel.org>
Cc: Tianyi Chen <hi@tychen.cc>,
	linux-kselftest@vger.kernel.org,
	Petteri Aimonen <jpa@git.mail.kapsi.fi>
Subject: [PATCH v1 0/2] selftests/fpu: Run all three checks and report worker failures
Date: Sat,  2 Jan 2027 05:51:47 +0900
Message-ID: <20270101205149.427665-1-hi@tychen.cc>
X-Mailer: git-send-email 2.98.0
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
X-Envelope-From: hi@tychen.cc

Hi Shuah,

I got [OK] from test_fpu even though strace showed "1", "\n" and EOF.
Only the first read runs the kernel test. Reopening the file for
each setting gives me three reads of "1".

When I made one worker's read return EIO on a two-vCPU guest, the
script printed 1999 successes and one failure. kselftest still said
OK. With the second patch it reports the failure.

I tested both patches on x86-64 KVM with one and two vCPUs.

Thanks,
Tianyi

Tianyi Chen (2):
  selftests/fpu: Reopen the debugfs file for each FPU setting
  selftests/fpu: Wait for each worker before unloading test_fpu

 tools/testing/selftests/fpu/run_test_fpu.sh | 73 +++++++++++++--------
 tools/testing/selftests/fpu/test_fpu.c      | 58 ++++++++--------
 2 files changed, 74 insertions(+), 57 deletions(-)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.98.0

