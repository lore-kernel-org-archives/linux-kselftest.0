Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518260;
	b=IeWnUgwWrgVStB8TK4Gz0mCARWoa/WBE0OS8Z8YKPU6JVsJsFTTbrqQhPS5/MYq4yr2N
	 tQKvwy0buA+o/Oh4L6wBHjoneyEWjuteHU3/QsFZoAX9MlpptCpCYUL6D1cnTwAR10o7m
	 hjNC5kBInd8n0OCnnbW6PetfR80KcD/rJm41gqNEgtj+xoxCZugv6iNIjgcIrmnOTyBcl
	 W5vZkquXyOcFvZrG8zJ0W9gCLTyY6q9gFClUr3x65CEXt6q14ptXK5cKRLkEfgL24w6mH
	 TQXkzsKRoI6njIJ/WSFFvUOT8drbWBmRM2OqkYfCcub3J6CSj19TEsrI1DGwRLR1KWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518260;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Or58Icoi0lEl3S0t2/bO4pqT8mznRY/cMaZo4gldU+0=;
	b=jU0b3pHKJF6WaaGRLMaJtIJuxTm04Rk8qj6SVDCpcKWESTy2D2MCfvlmcV9v6rniSFsB
	 j0+FjSUWKCS9HHGo5siZ4DWcEvF6dxrLN4nsQ9uHpUdVRR8OQQV6C1Mj5s+ebAe4PEkMR
	 BWUk6wsPU5ppXYlaL76nqpW4T6lXApAoY6WUAuR4WYS6ZegbVWka3TSdKBFLvWXUTKSdg
	 x6P690Ppj19WMOJ+tHVoMZTyaEVaG3y/rBAa66PBsgWbQviFXb/xjhGEIEZrlooQtTIMi
	 CoVv/NnxIEBosbklsw0nlyD69lWE6ngprHbQk2S9PHVV/otKQ8TjocUDcaluMflzfPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=J4hrctWR;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7578E606A330;
	Tue, 29 Dec 2026 04:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7578E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=J4hrctWR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=Or58Icoi0lEl3S0t2/bO4pqT8mznRY/cMaZo4gldU+0=; b=J4hrctWRYirs
	P7N2sm5rJEGJF8wN4R5laTbQhWxI/qxnWidLZrXK2OMOu5iep9AIGjYO55HG/TLTaRMqwbCwTwgXj
	+4SQXXC0ylLwv0B9CTmCfJPV//29qGF2gtcMoejgpzVoIxVjHaKKmkWKWYXbFq8zx7Sjk9B6bA7jk
	IGVYA3kNA3LdgHBrHdG9fCzLwd0k0e5LTQrNh9uXeQtQoa8aACw1yQHvMWVh322FTpr1vjfgaDjX8
	U1dH3WEaC5ZkmlAmf/2483iwWzr3WeiLVMrS+cZMLIN2A65LuFgSJzzRA6Kpijb20rVVX2PR3t4E9
	S9kLqOdwNDAtTkk1A+Vs1A==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xiOkg-00FOVn-2t;
	Tue, 29 Dec 2026 05:24:09 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests: signal: report the failures the sigaltstack handler records
Date: Tue, 29 Dec 2026 06:24:02 +0200
Message-ID: <20261229042413.4184360-1-eva.kurchatova@virtuozzo.com>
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

The handler records a failed check with ksft_test_result_fail() and
the test goes on, then ends with ksft_exit_pass() whatever was
recorded, so a failed check was reported as a pass. End by the
recorded results.

Fixes: 5ec8d6ce615b ("selftests: sigaltstack: convert to use TAP13 ksft framework")
Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 tools/testing/selftests/signal/sas.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/testing/selftests/signal/sas.c b/tools/testing/selftests/signal/sas.c
index 306b996ab365..4ca01b7349c3 100644
--- a/tools/testing/selftests/signal/sas.c
+++ b/tools/testing/selftests/signal/sas.c
@@ -192,6 +192,5 @@ int main(void)
 	ksft_test_result_pass(
 			"sigaltstack is still SS_AUTODISARM after signal\n");
 
-	ksft_exit_pass();
-	return 0;
+	ksft_finished();
 }
-- 
2.56.1

