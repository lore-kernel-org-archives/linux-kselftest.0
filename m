Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455256;
	b=wJNAg6nVexbxUTXuKbOzfFEgfKS1sX2UWuAWUQbNIjQ0HtzIHUtrRDkYVUFGUijBXpGz
	 qd6cddTecGI8ZFxmbgoKv9TEFLW4ag9wNs8hO6HvbDmVVuCxAzzHKj3VCmr5tica109Um
	 k5CKgmuwk3wF9wwPwpQ2f96esfSOyMlSKsDYse4ONEnMm5sORSUQj26rAFQ2BxbYGXWAG
	 gBoHaF0Jh0h1/xDh+PjMtUXdJK8/CtLGL/neGifk28BBBu0AzQJeELfXDEWIYLk9qSHtr
	 /eHfFB5H3npaA1V/Cpm+a8HkKC+265iMfutVRJ85/MVHxtkWqYRJ941XneX6az292vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455256;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fg06iV9LQPxeXenEqBI4P/SRDcAjVhfqNVnEuZoSuHM=;
	b=i6dC3gth7gz0R2K5KRJ4FKdmjSm5IuUfqREPGZPQc2KIh8cr1q8ZvESQaEq8FglVsLLo
	 SW6iN8yUs4KYOFX/CjB7wlrF2+7sr6nIXMXuFEAT3R4xHQMkn5xxkJEpCDggv9ljZi778
	 mZU8uwr4TUePKuiYBuhRik0qy+PbMvMJ9mMaM5hPFBwxnP4GaGSeagwh+ea6RU+Q8WpFS
	 jH0aEZtq4+TQHrjYbvbKI+vakZ3AkX6/OlaOYLHi36B5aWDkDSolU1WNS7R7eHcFpaZmm
	 UQZa1YG4DnECTf5fsyPWKqoAhSvbEObMAioIESAOzh4AoYf05neBII7z7EjPTY6jFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b="vGrV+Gy/";
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EFF606A687;
	Mon, 28 Dec 2026 10:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EFF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=vGrV+Gy/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=fg06iV9LQPxeXenEqBI4P/SRDcAjVhfqNVnEuZoSuHM=; b=vGrV+Gy/pQG2
	lUwhyNDgQ+cPXe84ggQaodxVypwt9NX2q0fnr8a64kyKRNqc8vYs32vpggJcXkQ6HSZGW1yskr1/e
	Adyy8fXLcmKMAZqN+5jgdU/3xu2G6RDxZvustf/Cv6C6xIo+hkc1tK4sQUsXu1y/3LVpA03XeqsGD
	cy4yA0qtX2HJh74QHmEERj3qz7s5tFbfYr9TUzs+fGWez0EoE2W5jT2q4LYZBXrtzKzDjeIrkdnMT
	kq4xgyIlZjxkecjcyqq5+kpgMwRRjjUp72eCsvZ8Xaylv9O7BxTvtZ3TAYTulrNWKfiFpa1qQ7Egv
	xsFxHhxRKx49Qw0IQdJWPA==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xi8MS-00CF0r-1W;
	Mon, 28 Dec 2026 11:54:03 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Bamvor Jian Zhang <bamv2005@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	linux-gpio@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH RESEND] selftests/gpio: skip when gpio-mockup is not available
Date: Mon, 28 Dec 2026 12:53:58 +0200
Message-ID: <20261228105409.3799780-1-eva.kurchatova@virtuozzo.com>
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

gpio-mockup.sh checks only that debugfs is mounted, so on a kernel
without the gpio-mockup driver every case fails instead of skipping:

  # ls: cannot access '/sys/kernel/debug/gpio-mockup': No such file
  # GPIO gpio-mockup test FAIL

Skip unless the driver is a module modinfo can find, or is loaded or
built in as /sys/module/gpio-mockup reports.

Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 tools/testing/selftests/gpio/gpio-mockup.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/gpio/gpio-mockup.sh b/tools/testing/selftests/gpio/gpio-mockup.sh
index fc2dd4c24d06..b13ccecd4a71 100755
--- a/tools/testing/selftests/gpio/gpio-mockup.sh
+++ b/tools/testing/selftests/gpio/gpio-mockup.sh
@@ -51,6 +51,9 @@ prerequisite()
 	DEBUGFS=$(grep -w debugfs /proc/mounts | cut -f2 -d' ')
 	[ -d "$DEBUGFS" ] || skip "debugfs is not mounted"
 
+	modinfo $module >/dev/null 2>&1 || [ -d /sys/module/$module ] ||
+		skip "$module module is not available"
+
 	GPIO_DEBUGFS=$DEBUGFS/$module
 }
 
-- 
2.56.1

