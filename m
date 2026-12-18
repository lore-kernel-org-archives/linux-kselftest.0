Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603194;
	b=Iwr2D/U/9a4wfoLnBBzjikYJvgJTGHwfEIHY7JssngV+flKI8tjrUzt5ddrKtgRgZUcw
	 c3G5shj/WiLh+55Vhnezj64m1VYPw49VxJQNLNiIpJD/HrO4pYZmBvHCc3O7l4WQsnLdn
	 Qx0FQkk+b48MO3OZv1KY7P7TqPafYJDUIMpRA84UJSmjNNBMKJ9XHRz5JLYx4ouXNTQ25
	 oXgDKwUPEcpEkCX0vkp5UIbKF+cgK7SV41WzEOsUjpSLL8L2at0qmrV7Oj0DA+MaA4WVk
	 dZ2ZgJr1IojHDyg195fCriVTK8W1G+fzAwryUmV+T9cyB6HEifRpTMWlBz6aVAn/7gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603194;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=B+ncKokncnu9nEwxFQ3BQbY8Uwnnrl3JpeT5Oogc2/Y=;
	b=MP4WJbtyIf8c9XlTWB9y9kS0vFVFMX29KoWNwtJHhVXIeT6k4txAUGnUqKRDk1rS4cp+
	 C6PTbh2sEd09Z6OxLPnsdL6GGbTQV41KNVikoSx12XV5Bc6nwXICDcI2nnZojhjyW88g+
	 cnIX4FSUO8ZctyvjpE7aPldrOyCcyV3Ekwqe71uW/XRctxcgco4N2UmNwkdDC0IDoEUQO
	 dHfXXC7tfb1Otja9TV3JqAFN6IxxKnJd90xKnQhOTPerZw7omGZpic3JLBLuqYjPI2ZoM
	 b6RgKyN0Be2KXWFzwf7Va1NSjXGhNQdvP4cWKV0uTcZdluIwP+obNhZNCRMdbOK0FsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=q48lJEeC;
	arc=none smtp.remote-ip=195.121.94.168
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3362E606A33B
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3362E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=q48lJEeC
X-KPN-MessageId: 248902fe-faed-11f1-b8d4-005056aba152
Received: from smtp.kpnmail.nl (unknown [10.31.155.37])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 248902fe-faed-11f1-b8d4-005056aba152;
	Fri, 18 Dec 2026 15:13:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=to:message-id:content-type:mime-version:subject:date:from;
	bh=B+ncKokncnu9nEwxFQ3BQbY8Uwnnrl3JpeT5Oogc2/Y=;
	b=q48lJEeCCffY5Q5bpuDS6lrDlu6gcCDtdx5SpVACy5XHD+EmhZYbph4gevmekvRpAynQjX1aPVx7d
	 BCS17k9NMHkBVUmV0Fa1s0gxsEPg20nEzcovM9izD4KbiMn1x6v9v3y3flFo3P2Rg9FyYBV9nnmaV/
	 nSMtvpUlm9DOokVrlFT0zPT3pEfKQ3wUE6y49IWpVpV3ljoV3j5+GT3TLC4DPJS2yjnbfmJMIANbfF
	 x5p7cfvADUOdgo8IV0RGgWu9l6zKFtpxAa44eapjtHDwSDTNDvRwxtkgbNT7lpa6M4qlp/QEwNcLpQ
	 Q01YNwR3kEMojlquZIdwgSbFFkuC5RA==
X-KPN-MID: 33|MFD5Yv4vRI92bMIIhf9L9BkplEE0aHcm5gTgHYl5KeVoAgNfJcnjoYl7UAhsP+l
 dEqI1I28GZCoYGiRVs42Q6VLrvrc7VTztF3/nVmOKhyc=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|TxoCXJfXq9JoKJ+3c6FTU2ykHVqtSPT3XEzm/n7c5mdYj0X7XhFdkaexxPrPhN5
 45IEGTxQmzDSQs2kW/Nhw1w==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 2464cbb7-faed-11f1-af15-005056ab1411;
	Fri, 18 Dec 2026 15:13:05 +0100 (CET)
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
Date: Fri, 18 Dec 2026 15:12:29 +0100
Subject: [PATCH v3 3/3] selftests: terminate the test output before a
 timeout result
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-kselftest-run-timer-v3-3-f3d43a5087c9@xs4all.nl>
References: <20261218-kselftest-run-timer-v3-0-f3d43a5087c9@xs4all.nl>
In-Reply-To: <20261218-kselftest-run-timer-v3-0-f3d43a5087c9@xs4all.nl>
To: Shuah Khan <shuah@kernel.org>, David Ahern <dsahern@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, 
 Hangbin Liu <hangbin.liu@linux.dev>, 
 =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re?= <ricardo@marliere.net>
Cc: linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
X-Mailer: b4 0.17-dev

When a test times out it is killed, possibly in the middle of printing
a line. The result line is then appended to that unterminated line and
ends up inside a diagnostic line, where a KTAP parser doesn't see it:

  # test outputnot ok 3 selftests: timers: nsleep-lat # TIMEOUT 45 seconds

Commit d187801d1a46 ("kselftest/runner: Print new line in print of
timeout log") avoided this by printing an extra "#" line before the
result of a timed out test, but that line was dropped when run_one()
was converted to the ktap helpers.

Print the "#" line again. Do so before the time spent on the test is
printed, so that with -T/--timed it isn't the "# time:" line that gets
appended to the test output instead, and that line stays right above
the result line:

  # test output#
  # time: 45.01s
  not ok 3 selftests: timers: nsleep-lat # TIMEOUT 45 seconds

Write the "#" line to $logfile, as that is where the test output goes
when per-test logging is used.

Fixes: 2964f6b816c2 ("selftests: Use ktap helpers for runner.sh")
Signed-off-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
---
 tools/testing/selftests/kselftest/runner.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
index e4d05c7bfcd4..09e80d03cf52 100644
--- a/tools/testing/selftests/kselftest/runner.sh
+++ b/tools/testing/selftests/kselftest/runner.sh
@@ -158,6 +158,12 @@ run_one()
 			tap_prefix >&4) 3>&1) |
 			(read xs; exit $xs)) 4>>"$logfile"
 		rc=$?
+		# A test that timed out may have been killed in the middle of
+		# printing a line. Terminate it, so that what is printed next
+		# doesn't end up on that line.
+		if [ "$rc" -eq "$timeout_rc" ]; then
+			echo "#" >> "$logfile"
+		fi
 		if [ -n "$per_test_timing" ]; then
 			elapsed=$(($(uptime_cs) - start))
 			ktap_print_msg "$(printf 'time: %d.%02ds' \

-- 
2.56.1

