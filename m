Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603191;
	b=qc1uyrRzinJ/UbDN9kiPBgQHWSiddjRJq82FQIlL6pPZ3Ot1kYpl5TtUrPx6zGzz0ehy
	 5eVFeKETJVWGR5XoGOyZrjT15lywKecQaGCYyLIIR1LxuP/IIpxzRxbvea1fwjDETmb2t
	 XgYsxrdLZ3p958yGjvFUQCczxSlEA9sQ0G7ajgXr2mWDzVgJ3M0rK57uFQ9qEreGnUWG6
	 lcNDfr1WmBNryRWMySdl+aojpxMaSYuR92sx5XHqzT23561qEYASEBq/hSIGUcdvhZCfT
	 y68QbB6MPuRwRVJBHSFwvBo0b4Vq20KmL8SNy1sbl9CAgVWJCCve7SuB6eFAuofW1tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603191;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ucooENPhYQ/GWB6u9rFFxu+ib/S0t3HeXZ+90CIKmtc=;
	b=ri9LPtcgTU+ujSAbVWmf4vMn+8wBFxIHvpeK3FV89Rd2De4VnQCRWFYauGQUFpN/hEXH
	 aPjXeQmr0TjjlIX0gk3oqyKR5zi3myYVdcUIYtCgGsJzgrY2dd3eG9T7s123dPa2bwixO
	 c5RTY3/Vz4Ida5h3jpCR+qeEjdJu14I9pzfssE9TqbHvjLjnsIFV8gObmBaQnrky8LzjN
	 +CKeqsDMiU4+V9FTaUy3bMOVUhCpIMiYcwhGUqlRut+4cqixSLot2E4SrNWXyYOt/KhN+
	 wB37qj/UljiGli6w9ELH+37JpraWN7aY0U0qRQvuySrVNVbINMElxs/2vGSUZw3yRuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=ZyixUBsC;
	arc=none smtp.remote-ip=195.121.94.167
Received: from ewsoutbound.kpnmail.nl (unknown [195.121.94.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FFF606A683
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FFF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=ZyixUBsC
X-KPN-MessageId: 219f9b28-faed-11f1-a69b-005056abbe64
Received: from smtp.kpnmail.nl (unknown [10.31.155.37])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 219f9b28-faed-11f1-a69b-005056abbe64;
	Fri, 18 Dec 2026 15:13:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=to:content-type:mime-version:message-id:date:subject:from;
	bh=ucooENPhYQ/GWB6u9rFFxu+ib/S0t3HeXZ+90CIKmtc=;
	b=ZyixUBsCf4/+ySyZunR3xlqxZ58oWHnC0b8GYI795s3EtxkFnszshxuLyRUKzzwcwP4fTRhHiGW13
	 Zgjdz0522FJC8BprIoMEIKEpmP4dCJlxjV4cO+NNlXT3vuN+ZQH9D0AYcA9oQmKbiJXrIRPkBAVJsK
	 /vvoiY3WkgLfi0ManlrCHxUO+7m998X/dr/OXJUcTCM2gRwGLtvCn8Pafr796Z6vxu+4C1aMXIfxZR
	 Z7bYyA0duI+davbXTiXZeri/FhK1D0YZPgSQyghDWtBqnW6vHGk4Xi/ITO0i73i49kKwS3DaH3v9yf
	 xUEfOMVTgH4HJ1sZxxV+tRV/5TA0TVA==
X-KPN-MID: 33|Wimih5hTrTIRCK5lKPkaQ7PrFuT+UqUGqT6Ku9BnR0blFlcnpaMlZZSmYNJgfwv
 zIs+lIZA/YL4ezQRehXOhzlfi/sHgvPsg8bji1l+7+g0=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|56sR+h5Sq1wSaO9xB8nCPFjsmRgpkea0KwoW8FK1T165M8TUXcPtMCInVnBbQ1i
 +2+8VpNMm1nlUog+IiuKXww==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 1f153642-faed-11f1-af15-005056ab1411;
	Fri, 18 Dec 2026 15:13:00 +0100 (CET)
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
Subject: [PATCH v3 0/3] selftests: add option to print the time spent per
 test
Date: Fri, 18 Dec 2026 15:12:26 +0100
Message-Id: <20261218-kselftest-run-timer-v3-0-f3d43a5087c9@xs4all.nl>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NwQ6CMAyA4VchOzuzdQKDk+9hPAwosjiH2eaCI
 by7g8REE45/036diUen0ZM6m4nDqL0ebQpxyEg7KHtDqrvUBBgUnPOS3j2aPqAP1L0sDfqBjna
 9UG0ueJEDknT5dNjraVMv19SD9mF07+1J5Ov068ldL3LKaC6UFLKBroDmPPmTMuZoDVm9CD8Gs
 H0DklHJtFIxJUr2ZyzL8gGJDAbH+gAAAA==
X-Change-ID: 20261117-kselftest-run-timer-df3ac531652e
To: Shuah Khan <shuah@kernel.org>, David Ahern <dsahern@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, 
 Hangbin Liu <hangbin.liu@linux.dev>, 
 =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re?= <ricardo@marliere.net>
Cc: linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.17-dev

For CI/CD purposes it is useful to know how much time each selftest
took to complete, for instance, to know which suites to run for a
quick-fail diagnostic, or what percentage of tests you can expect to
complete on a paricular --override-timeout value.

Add a -T/--timed option to run_kselftest.sh. When it is set, run_one()
prints a KTAP diagnostic line with the elapsed wall-clock time just
before the result line of each test that is actually run, e.g.:

      # selftests: timers: nanosleep
      # time: 12.34s
      ok 3 selftests: timers: nanosleep

The other patch of runner.sh fixes a bug when using --netns in
run_kselftest.sh.

Signed-off-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
---
Changes in v3:
- Add fix of a reintroduced bug where runner output may appear on the same
  line as interrupted test output, magling it so that it isn't in
  parsable KTAP format.
- Link to v2: https://lore.kernel.org/r/20261120-kselftest-run-timer-v2-0-9802690a370b@xs4all.nl

Changes in v2:
- Dropped convention change from the series (as Shuah requested)
- Link to v1: https://lore.kernel.org/r/20261118-kselftest-run-timer-v1-0-53a838b2d62b@xs4all.nl

---
Jori Koolstra (CIQ) (3):
      selftests: pass the timeout override to tests run in a netns
      selftests: add option to print the time spent per test
      selftests: terminate the test output before a timeout result

 tools/testing/selftests/kselftest/runner.sh | 27 +++++++++++++++++++++++++++
 tools/testing/selftests/run_kselftest.sh    |  8 ++++++++
 2 files changed, 35 insertions(+)
---
base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261117-kselftest-run-timer-df3ac531652e

Best regards,
--  
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>

