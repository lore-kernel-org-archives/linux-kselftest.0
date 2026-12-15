Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344726;
	b=b9B4RJNtBHA7jUAgXHS9W+2gtDlje56AmEku8mwfhMRDySGGnXy8YAhiaCivVUVCxc6W
	 0ll5uyIn4agEQYeeg45QYtmBLhpBRM09oGQr4f8KFvXurFfW/QK49SUvNa+bWxkMA3vtI
	 L88DW7mN6/6zznH0VO0u14zPRxV26CKmqOIr6wmxAs5eP8HKpoNPIyGAilcJF9j3VrwT4
	 kdhcl8mfSYspMzGspfOvBEIpMg5kfR5F23CU89LDFS8PEScrQhgAgGCrTI9+Z6t4ioU70
	 LzoykeLMaY2gzjXTNoSea9IJWDt+ChfSr+ly+7oFqEUf5TjaRVmTtdoHZa5OWAJcwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mTRbeW6mgerv4AKRvBWmVxp0RZtlX7EEfQGFTMQA7iY=;
	b=4N6Yx3lvHNUux3SDq5qfn6UKQkDp/GQN5crPQWF4EocMNwAkYjlQIdAtoQBf/1IrqaNY
	 UD00DzdxdSf90wWqQsuio0T1Bje14XRoCeSKJH24hETZ9sm90/7p7lBDEOUgcAkQp7r1X
	 ic4/pZ+rp7BWlOoggXJNkHEc34PzmFWJFa7jWiJXYUg2EJ8faTI5uAPOFeMNTLgdXNNP/
	 DM0emLTncbmluBB7g4+E6aM8cefOC9SLKFcwBvJvOHyZJS6ARl/lvFFjlpWzpFgLekyb6
	 10bA+9ApSCK8GoldPDktAYnKmJhCcxsAF2eCaPyUV8Pyos15p4CnGdWNNAGqBhU5AEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZoCNBYqx;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93459606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 14:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93459606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZoCNBYqx
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so544229f8f.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 06:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797344724; x=1797949524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTRbeW6mgerv4AKRvBWmVxp0RZtlX7EEfQGFTMQA7iY=;
        b=ZoCNBYqxWMPpl1X03h4hsy4yYQVp0lCJj02EnSRvtgybBvPm2OMTM5JjMyRwCHcY3c
         m8CeGdSyhpA1WTDWmNtOQI7r45+kt5gqMnCLceqeyTdGI+WjLJPZjvbMN+mQhfI5TsZd
         S0dKWLywq/i65O+eyjoMMKiM13nwzOOdIyHzqWnhKZekn5iZuhSaLoWti2PSP9Nx3L+3
         mmO2g+cMTlEN64ELV2/JOcquf6TqJMQ95aja/Nw6k/nzulK27diQhRCfwVxPZq68gyEk
         BMzYQNn5llHZ0vvuJA7IF9OePxJL0B+YvHfMRuFtnfS6ZEi9rlkwui17Z/CIMztwNM4f
         c+dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344724; x=1797949524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTRbeW6mgerv4AKRvBWmVxp0RZtlX7EEfQGFTMQA7iY=;
        b=EUuDw8i1ssXFPbvBrgvX9exlV+AcrN6StlbFaTLYet1Vpx7nZyoVsqzZzoLEzruSwh
         X2oaKM+hLSuathKH+r4BYJhFDKugdLZBs0KHCC73jeM4ON1h0r+tYamDvN8OOJUGscF1
         ohNLiJymIfEXClBXZ1nipZgZNTKzmG314YsQcdexjBUa3ZfF6cpuNKhZtOy7pxQVfJZ5
         Yab0wcrzi2LCXH/AnnIeqR12pKFByaXilhZOCTwXUNO3TMsS6/A0XpyeRAkVgVFbCYNI
         kkNWRc53infHAOLKxxnUbHrimTQJqxVGKFONaoN3g8cjKVSGVX3O5Gs0vAfD/gW41mdK
         vbJA==
X-Forwarded-Encrypted: i=1; AL+hErHacVV7MjnwXo/QlWMX2r7xIELlM7GNV7GnClt6CbFAIGbD2BRnvcKsw6CQOiAcKiCyZV+XZBbQllwzlyuYoVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG4n5QTm4OSeeVRyi1mu9I1+G2k76TgE7tzERbOoAu200GUpyv
	Yv9L1nMLCTqqr3Wek6IgVjod1zZhxPODA5of/bLFvXsh2m1A3nrLyYh8dWL0sXh8yUU=
X-Gm-Gg: AZFdTZfS1VXRnJ208hRAtid6AyYF1cJTD0cAFno4+etFPRfVTZlnkw3dh+ucjbZDbow
	cEFt5/R/s/ABrks/JYVR0SRXFuSqeEvic8scx7Ndf3do0M4ww2MoIkH0cPO5ab/OcBf/oRXYjUS
	sDypEuSp9DaopvuyzE55FMohCKuLb2cupXUBJB+qzziuXjlKq2QR2HL8w4sgrzNMdZNw3AeoEFf
	ZRAYTKGV952RG3ncuPWnV6bmPgKblp1Yi77KpyZpIGX39bGq7sdPPU1s5Q57orrBGrmD6ftsgf2
	OZ203bZS7nG/rKDaM8PQqGWX+3EGg/kZZobMuQNQCoTLSHD/CrG/zKc4D3Pzg4vl6p4V3FiCUa0
	oUdMitwggfnPXD1gRkOJiwoYzSKmwWSRbtSne9+vAxj5LYTybeALWebkE2rN5xKiXgIZmxeBa5W
	hkiylk5jH02o6XfLI4SINj4NQONoey6m+skumkDPkTU067oEPmcE1f3iqLfKcOoBrrZqQDr1emC
	s+JFwUFOzfqiZFL5+qpR4nDvpg+6yyzxun1MJyMAMNw732h0jYiinGNuSxCXCMzj7JGff/lNUOF
	UgIpwQ7U13Xx34GLGo2k0m495r2WU5+2pjoqfB6oGQ3SJu9NLbAcclqAnw==
X-Received: by 2002:a05:6000:40cd:b0:4df:5f43:cdec with SMTP id ffacd0b85a97d-4e5590ce6camr16553687f8f.55.1797344723890;
        Tue, 15 Dec 2026 06:25:23 -0800 (PST)
Received: from localhost.localdomain ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f2952fcsm3831971f8f.49.2026.12.15.06.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:25:23 -0800 (PST)
From: Petr Pavlu <petr.pavlu@suse.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Aaron Tomlin <atomlin@atomlin.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests: kmod: Remove the kmod binary and version checks
Date: Tue, 15 Dec 2026 15:24:46 +0100
Message-ID: <20261215142518.11252-1-petr.pavlu@suse.com>
X-Mailer: git-send-email 2.56.1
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

The kmod selftest checks that the kmod utility is present and that its
version is 20 or higher. The version is parsed using
"kmod --version | awk '{print $3}'". However, "kmod --version" prints two
lines: the kmod version and a list of compiled-in features. Because awk
prints the third field of every line, the result also includes a spurious
feature if more than two are reported. The version comparison then fails
with:

  ./kmod.sh: line 119: [[: 34.4
  +ZLIB: arithmetic syntax error: invalid arithmetic operator (error token is ".4
  +ZLIB")

The version parsing could be easily fixed, but kmod 20 was released back in
2015, so the check is no longer very useful. Checking for the kmod binary
itself is then unnecessary as well because the test only invokes modprobe.
Therefore, remove both checks.

Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
---
 tools/testing/selftests/kmod/kmod.sh | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/tools/testing/selftests/kmod/kmod.sh b/tools/testing/selftests/kmod/kmod.sh
index 7189715d7960..77b6b1ce14a2 100755
--- a/tools/testing/selftests/kmod/kmod.sh
+++ b/tools/testing/selftests/kmod/kmod.sh
@@ -104,25 +104,6 @@ test_reqs()
 		exit $ksft_skip
 	fi
 
-	if ! which kmod 2> /dev/null > /dev/null; then
-		echo "$0: You need kmod installed" >&2
-		exit $ksft_skip
-	fi
-
-	# kmod 19 has a bad bug where it returns 0 when modprobe
-	# gets called *even* if the module was not loaded due to
-	# some bad heuristics. For details see:
-	#
-	# A work around is possible in-kernel but its rather
-	# complex.
-	KMOD_VERSION=$(kmod --version | awk '{print $3}')
-	if [[ $KMOD_VERSION  -le 19 ]]; then
-		echo "$0: You need at least kmod 20" >&2
-		echo "kmod <= 19 is buggy, for details see:" >&2
-		echo "https://git.kernel.org/cgit/utils/kernel/kmod/kmod.git/commit/libkmod/libkmod-module.c?id=fd44a98ae2eb5eb32161088954ab21e58e19dfc4" >&2
-		exit $ksft_skip
-	fi
-
 	uid=$(id -u)
 	if [ $uid -ne 0 ]; then
 		echo $msg must be run as root >&2

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

