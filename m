Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390892;
	b=25lgPTHmL6/VpHMH+paSLahhU7+Z85eEFaU40SYjoY6Z/1NTcpeJXJpgdoNcVk45MwNg
	 40mhcfOAthRdS7aRgCDL1M9YopBC/iCNTJWTRx1rDgK9ghmpnu5xkGvK+fKsH0+wOtC/D
	 ibsiO9ibKbplbIocvrMXXSPoD37qxMnlL6pPmfSrrWtUPuP656Ql8PIagNqQCSWZIg1Qw
	 uk3r9gMZ9dcNW3jlwkw+3sJW6BSTLZGkAstrpyd8CE0QBtB0bbt0LVWqgcVMntyc37nMv
	 BtOVowQZHzQu+cDGl+seV/+O9iZt4WZohBAGNhq2h1bXwSm9zZf16exRjf80w6S5Ucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMC0dr0jBcVbQ2j0lGw9YnuKALzv039pa0hce4X/fGw=;
	b=Wj3dhPYrtjHHaVSbxHgh54ABTpzCAoqJfHAuHZWddPvztt8YeaPohUpSpWUCT/iS7Ven
	 E7cOvE9eagE7J/4oU25pLHWCu8rFCKqgH3JNIGf2+wdZde8XHoZXDY0djE8bxJLP/1coc
	 aqYSJDj8Nuw5ZOIoX3Zwr7c8Hk1NrkhHMppK3UYc2QOWgJdJZ45rkLQclq52mpNNczZKF
	 p9rtrmj64TXwByQTClCQVkuVNglVrrl5waXQU8CnFbNvm5ATmf/fhKj9FGXekLITTkLzE
	 IkKHIxZJjtXZU64WW3a2xGBPX+8cf8nElvmSEULNwcjc0Qs9qQ6Jy+IlmUV+OR/8Qpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVdWlC1P;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A641B606A326
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 17:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A641B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVdWlC1P
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f47a86637fso23832715ad.1
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 09:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390891; x=1798995691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMC0dr0jBcVbQ2j0lGw9YnuKALzv039pa0hce4X/fGw=;
        b=TVdWlC1PQ45oSr5oIIlN6sovnj6U67n8EwdjyzIg4Ta/Rx03VqzM+LQfz8ggnIfnNh
         xERdcYYdNJ94lgm+m7MbS/qV2iUgZ7IzYJVd7+xooV1/CA4UhBpa6ElZW1NSzWjnYIOo
         L+d+m4QYKpjwHl6855xWWM2ozAlv6kqxczakXSKEogIjlXCId3L9K7e4UuLpmKEGh8r5
         efMK0FOV+SaItz7ltR+0tMr/AuvzWM4JXHwhn7JAEV6jgt4wiGFCAJMba8IYPvmr/6L6
         Jng/SREfZ3fteGPqXQmXMFGHxAVap0A8L0lmaAxKUz/PwoKYUznzgl/sijVY9waElgjR
         gp3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390891; x=1798995691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMC0dr0jBcVbQ2j0lGw9YnuKALzv039pa0hce4X/fGw=;
        b=S3NrotpiE6jdMpT5UtsRLfZBUxazvNtEsJXiYrXU93rG8O3Vl1e+T2yRWPS45EZj9+
         mgqyeT+iraib5T4a/XACmU7tPysAL4SZZTeeIksqsMp3p+Ea4a3NQLh0GJHWhGqM3Pzn
         DxRhUnvv/tIpAaPgtDmuAzUtPQIrOuVVBANwWXOARryCr2n/2zXTX5GqnWAaPPxM0lGX
         HGOxi+7/yPV9j9vQOkJTGRbqXGSTZBenEUVN75uztf9t615VO9DVSxXSXfkyHtGRRYqn
         pCN/VP/VTtiGZH49UrqH6QLNLQjJ5V3ukhLUjKIxWtbGYEn87MmGVyn1Gy3xG0V7HUXr
         Fc2Q==
X-Forwarded-Encrypted: i=1; AL+hErHwqmkwsNInmx51xJzhRqhttXWM1hvQtmtgPiq3+lxrFLBCYhL2JLfN6s0an5tZlCZ7n6Gaw4rBp8dFLvHvgBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG84N/Mou1dRh2Lzbnpzhu7YkuRBNj6SipPAwQn8qtnnf9qNmZr
	7oVTxTmVBPiqxVeL2GAgcNwADsMEtemvlbFndw/nQR88h3OxFTZ72eFo
X-Gm-Gg: AZFdTZeKfi6ZYORw2DjM7ezUzYaORAbFzSpBq4xvGsT16Duze0qGc8Rm+iUmsuHA/Vq
	pLcVwXj3GGOBXdnM9zFLGDz/OE/Y/7JGlKwbBCBE9GpYNKe80PjyjE023/HLdIcccn+0uJY6yts
	2/U6YBUHTDs64Oqp67xB3mXSiZ9abYtRkqxJnB+wU40jy+ENzbSKAFcDhZkInTiygbFkylxiSJN
	K/h8dJBLCxnhDMDUoS0lZgadi8XqVk4J9NzkU4FfpNTMTu31aAi94gP7WkcCDAWUcJGdehQjzuF
	oVjrvZE++aciVvdHSR8D1wO1xZqivEVSsjoACan2VjzQoNPLFezlECiLhym8aFlxwdlAcRYpjvN
	SqVLB8K7vPVLqLPV3ejrwUuzaWvC2bJMYSYay79/Prbrn0YT6pMJABiI31wt04j+rIc+0KNunkx
	vK65XlwBlTuR3uPSdBFl1n62X4iFiccGzUVzouITVSU1uQYe6U1OEtsFa5EgIafMa/hkR4RY5nv
	NBzQIDKdRbiix10qfWaX8/iyLwPe9wDZtu0t8ak0hxvJ9kDckuNmGmFT5KgEuCTwxY0P8QQktZ6
	fOOGEJwvp82ZD998Oat5sVAxKSF8AuMd8DdTTi1x0gSzb0jQAbh+UTMw9aKk2ArPUqcKRhmmkzE
	W9Xmf+N3LmTnagqM3sRP8NZGxVT37FDUn5bDvAyHTd7QiM/b+brJVtj8z1Kqxop00Rg==
X-Received: by 2002:a17:90a:d88c:b0:3b9:5cd4:1ecd with SMTP id 98e67ed59e1d1-3bbbb456e37mr13338957a91.37.1798390890889;
        Sun, 27 Dec 2026 09:01:30 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:30 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 02/14] rcutorture: Check console diagnostics after in-place reruns
Date: Mon, 28 Dec 2026 01:00:55 +0800
Message-ID: <e6a0555196ce82ab22cc570965d3bc7b51675158.1798390398.git.kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798390398.git.kunwu.chan@gmail.com>
References: <cover.1798390398.git.kunwu.chan@gmail.com>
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

An in-place rerun can leave --buildonly in the original log.
kvm-find-errors.sh then skips the new guest's console diagnostics.

Check those diagnostics first.  Report a build-only run only if
there is no console log.

Fixes: f121fbbdafeb ("rcutorture: Permit kvm-again.sh to re-use the build directory")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-find-errors.sh         | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh b/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
index 28981007465b..3c87c1974ff5 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
@@ -49,17 +49,16 @@ then
 else
 	echo No build errors.
 fi
-if grep -q -e "--build-\?only" < ${rundir}/log && ! test -f "${rundir}/remote-log"
-then
-	echo Build-only run, no console logs to check.
-	exit $editorret
-fi
-
-# Find console logs with errors
+# In-place reruns can leave new console logs under an old --buildonly log.
 files=
-for i in ${rundir}/*/console.log
+have_console=
+for i in "$rundir"/*/console.log
 do
-	if test -r $i.diags
+	if test -f "$i"
+	then
+		have_console=1
+	fi
+	if test -r "$i.diags"
 	then
 		files="$files $i.diags $i"
 	fi
@@ -68,6 +67,11 @@ if test -n "$files"
 then
 	$editor $files
 	exit 1
+elif test -z "$have_console" &&
+     grep -q -e "--build-\?only" < "$rundir/log" && ! test -f "$rundir/remote-log"
+then
+	echo Build-only run, no console logs to check.
+	exit $editorret
 else
 	echo No errors in console logs.
 	if test -n "$editorret"
-- 
2.43.0

