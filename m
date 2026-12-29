Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798567792;
	b=bQoleINs8udUuiK+/4ezxfMjwGYkycIG6SuHgln+YeD+WoN+CT8wdsfsJRVSYl86D6if
	 ecDW4vNCKO8CrpOnoAFQnTOnTA5HCg/9ZS4RrC9deaWBh1QTYg+yEmre2Z5z5vQHF4xzX
	 cANq1EsViv5bB/ID6oM1UXBdxyMHTDBYjolNx/Nr+0NOuU1BYVxesYQbFrg+hzx7cGL5I
	 i5HVClkWhphDr0nHI2/zqqpqt3mqYJCXmF2N7Bi053oObgpiPQB9j0PHFMbefXfHaofuI
	 QyjjhBe24S+9RyYr9QUOVWlULfxMJKPIxpuJaF6sR9+yFK6qBIGleEAyVVr5tCTEplQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567792;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nY76RmjQf0dmn8lHTjyZltYcIKDosRz/TDsjOsU6ivk=;
	b=aeYRlVc/DITYC3+iwhhjx7NCwQnc+UVcykO/o76W8NxhmM5TBKKcfa9s7+mKuCCB7PVy
	 np2rZrBxJ9pkpF/QdTBeQcfay3XbWhpOoji1kLm0i8QQO7lwPblrma+mUsCpiDdZy7bpq
	 g56/yR8UE7x7apb789W+TqFjo32cRI0eCvN/m3/rRZyN9Jimr/j2xA3qDa7cMCv1AnV11
	 J/59mkfNVylA9Ap1txzEbX4YI7Szhvf1UGBzPUZSmqdJdXLW1J/GXBdS//9A58FkzrVRA
	 89lq1HQYQh1YMUldIJtoAikeLu+/EDAUFrIaDFmg9Hgj0grcquxK3lCY6gMUWdUfr5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqokg0tp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F05606A68A
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 18:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqokg0tp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798567791;
	b=SaOk+0TtHhEzdZyrrJouXBqJckwv851kksFsJqO6fFkw+7GZD5QdZ2YVPAboqFcsocbT
	 g6x1faQjDFmAAykPyo2Lu3VyRM85L7RXSfdd5+kaZ89dbZGiXDi3M/OotZCtulm/25ACs
	 ZYp6AuEvRKpAmy9av3DVuLte+htNa85oGOArtXrJjqMdYLVermuQ/c7sc22t4V4RschdF
	 Ss+gNEZwhC/5buwxfs6EUAW+lyl6C7mwuC9dP9C9B2vXDY23F/i+kFNr+idS00tyeL8by
	 fAGnmqzaRRRzluVNYArXCndWOxWjmZI0JHr2x/Xhr3YSWi+tTe7HgUi3flusFy4/hRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798567791;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nY76RmjQf0dmn8lHTjyZltYcIKDosRz/TDsjOsU6ivk=;
	b=eiIvenNk2aRNNwJPk/NMz8oRPC3qRh0rZFeRrtGF0axQo28WRQZFZb9kH4EEPJ39c/Vs
	 AfjEj6AdUm97O0L9lKkdaZG7d9m81whvtFpt1TBNPmcIIyKsJ5C66JM9Ju9CO6Escrmzy
	 gwi0EpSkFs9Qg40PXwNoQdPuPe/APdsfAyxVn20wpBwj/DqhYWYxje5I1KqDx2+YFUcX6
	 h2isx3tWuxQzgen+ZUtL31vMp/oDzjzHnPkSJUzZb0mkqUNHMXvAfIZwcBGNOUdlX5uTz
	 q+nOEIi5vTSs9oJg+O6MGaNkVfPXTKvd5Vpw1GP7YKWOC8EUPQU18RN4YmcKbHQxjKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 398F71F000D9;
	Tue, 29 Dec 2026 18:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567791;
	bh=nY76RmjQf0dmn8lHTjyZltYcIKDosRz/TDsjOsU6ivk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cqokg0tpqAjX3SJmH+z4AyBJDUQH7GdYDSX453NJV0T7jZV6HPzgty4oZR1T6Ys33
	 wwDzxsr5pZKH+K2go4mewlFA1aVrkM75axBVs/OS68ehgEdZ6QzdwTTW7pIA4xU283
	 eUlHV3DtcvvEOuTCjOYIPAdINe75OweDZvvMgIHnCZQmTn1+Mzp5ORSeobqY2xXZVj
	 COBp4jR78MTOv7DckZ0yjpyzwrUNa5Gxf3Fy9Oh0+sn6eZDhqwsqXERtVnq9Vu98bz
	 OliSVJBs+3cWDWmYmAYAsJQT7lhWk9iuN8wCZc+brDMzKRlkjjHCiiYRde89el9nNB
	 MLr6NO0lHKVvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8D0E25883E;
	Tue, 29 Dec 2026 18:09:50 +0000 (UTC)
From: zengwenzheng via B4 Relay <devnull+zengwenzheng.ncti-gba.cn@kernel.org>
Date: Wed, 30 Dec 2026 02:09:45 +0800
Subject: [PATCH] selftests: Honor O= when locating headers in standalone
 builds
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
Message-Id: <20261230-khdr-v1-1-4880c8653e4f@ncti-gba.cn>
X-B4-Tracking: v=1; b=H4sIAGj3M2sC/yWM0QrCMBAEf6Xcs4E2rUX8FfEhl27NKUa5qyKU/
 ruJPs4ysysZVGB0bFZSvMXkkQt0u4ZiCvkCJ1Nh8q0fO9+37pYmdeDDuB9m7nkAFfWpmOXzuzm
 d/2wvviIuta0GB4NjDTmmOt2DZNq2Lw5g8gZ/AAAA
X-Change-ID: 20261230-khdr-eb8654fb3b4e
To: shuah@kernel.org, linux-kselftest@vger.kernel.org
Cc: thuth@redhat.com, mic@digikod.net, arnd@arndb.de
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798567789; l=2388;
 i=zengwenzheng@ncti-gba.cn; s=nctigba01; h=from:subject:message-id;
 bh=aglqTOskVplUEZOcvWseQJLhz/1M+oaomkmJtt08Cbo=;
 b=pLWdhKrtN5zgQxTGbTQbwtAeKDEsw9w+E7QPp7rZQsMrjSMtu2JjFu/odcRc+SLUrD6ts54SH
 UEBW2SB3IN2CiVVExwFZcUnpjbHrQ2Jswt+DPi2lHfmemfwt+f+JMlh
X-Developer-Key: i=zengwenzheng@ncti-gba.cn; a=ed25519;
 pk=mzZOBwIIcXrlIx91GE+d+0VlVsFSE6X9j6CF09cRh+8=
X-Endpoint-Received: by B4 Relay for zengwenzheng@ncti-gba.cn/nctigba01
 with auth_id=2044
X-Original-From: zengwenzheng <zengwenzheng@ncti-gba.cn>
Reply-To: zengwenzheng@ncti-gba.cn
Content-Transfer-Encoding: 7bit

From: zengwenzheng <zengwenzheng@ncti-gba.cn>

Building a test collection directly skips the selftests Makefile,
which normally exports KHDR_INCLUDES. The fallback in lib.mk always
looks in the source tree, even when the kernel headers were built
in a separate output directory.

For example, after building arm64 headers with O=../build, running
make -C tools/testing/selftests/vDSO O=../build ARCH=arm64 with an
aarch64 cross compiler can pick up the toolchain's older headers.
The assembler then rejects C typedefs in vgetrandom-chacha.S.

Use the command-line O= or the KBUILD_OUTPUT environment variable
to locate the headers, resolving relative paths from the kernel
source root. Keep an explicit KHDR_INCLUDES unchanged.

Developed with assistance from OpenAI Codex.

Reported-by: Arnd Bergmann <arnd@arndb.de>
Closes: https://lore.kernel.org/r/33492528-ecd8-444b-a42d-d084857a57cd@app.fastmail.com/
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
I reproduced the assembler failure with aarch64-linux-gnu-gcc 11.4.
vdso_test_chacha now builds with both absolute and relative O= paths
and with KBUILD_OUTPUT. It also builds and passes on x86_64.

Two other arm64 vDSO targets, vdso_test_correctness and
vdso_test_getrandom, fail with the same diagnostics before and after
this change in my environment.
---
 tools/testing/selftests/lib.mk | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/lib.mk b/tools/testing/selftests/lib.mk
index 506cb26510e4..d0ab1b7e473b 100644
--- a/tools/testing/selftests/lib.mk
+++ b/tools/testing/selftests/lib.mk
@@ -75,7 +75,17 @@ MAKEFLAGS += --no-print-directory
 endif
 
 ifeq ($(KHDR_INCLUDES),)
-KHDR_INCLUDES := -isystem $(top_srcdir)/usr/include
+# Direct subdirectory builds bypass the selftests Makefile. Resolve
+# relative output paths from the kernel source root as it does.
+ifeq ($(origin O),command line)
+khdr_dir := $(O)
+else
+khdr_dir := $(KBUILD_OUTPUT)
+endif
+ifeq ($(filter /%,$(khdr_dir)),)
+khdr_dir := $(top_srcdir)/$(khdr_dir)
+endif
+KHDR_INCLUDES := -isystem $(abspath $(khdr_dir))/usr/include
 endif
 
 # In order to use newer items that haven't yet been added to the user's system

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261230-khdr-eb8654fb3b4e

Best regards,
--  
zengwenzheng <zengwenzheng@ncti-gba.cn>


