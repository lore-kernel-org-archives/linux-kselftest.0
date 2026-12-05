Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796433441;
	b=D86dM9/tCbvKQuyclDpVioQSIfNwJeIq2aP/uOALkva974WtOg0OF7XY73NMOVojtkUz
	 NNe6YTAaY4BAqx3L36pfFev7x4PIlb/ldLyK0Q8oCMYH+Q2dyT27/0pQFJau+0pqdONbT
	 f3p/T0jmlug9uYBuCoSNyjTsodzV6NYAduOKgcLh7ms751v7F6Hx4wM+tt/W7361Denqj
	 P1vapMJTgzJnd4fbCaGLotSg3uVzCmxROfaa3V0JN27+bwgglFgbVHGVx2v42yNn4SiUt
	 sZ0XvFY1JXzmS0bGLGlfMfT3tGnlyzWUj+YajMvFak38bsgzG3ysM1PWSxHh0sSa7BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433441;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NjnHOZJGFWtoydI5R8B8gl2Qo6X1sL9G4AFRwYsX8mM=;
	b=SEbVsJGQuVaWem9urao4GMik49sFPC4bH/eQly9PHeKFvSYQkkjMXKaNbr5a5eB4i7zw
	 PiOV4zSBDF9+FNsDMTS587AyPfiiIWarffjGahUr5O2tXFBU20FKH7N9mALC16Ip6V/4i
	 JzPg5CYHKXF3LgZdH+I79Rf6rTWBJDsl76rxCe7GO4BttrQ7NX57+QuZYpl2eWRSbxbZC
	 xZ6A1sJSqOIJdpf7HIxSmzYHXiPHUv7IQja6j/WyfYqOxhFg1tDKNgSJuLivfb6zkF7AC
	 4W6qjJrIy1x0UqDRbw2flUHqw8u7xD8AuylL2S6YX3h6hoTkxNdD9ALXMv0L24rPiGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gps4XcTV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9CC606A32D;
	Sat,  5 Dec 2026 01:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gps4XcTV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796433441;
	b=RodvdqoMLZGpYAQcoMSrPsLlgsKq+kuHBSkwT0GoCZoiz6lqriNva++ktvLwCzi3dvxu
	 Ij/X35+DgRnVhRsYGLS54qCzAZJmEJQqcmCV/wlpnG0JAwrMpxPvXszBs3FAUoUtizulG
	 ApRIYfnYflVaZvvn9hkr87lqvODl866O8FMkQuPaem7b+l16rwxkavpwEJlGQyxw+Dmwl
	 NYj6oh6S5Zh2mIStwXyn7nTgrKWliOmlqkDJN0I4bqA4L9VwONNFwH7oVvc3u8H/v7bma
	 vRY/A0wOsrjHPLLYWFviINaDGyUmYcYfZRlCGT0X/rMocLGyPkXxG2rX/lbVb+GYq4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796433441;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NjnHOZJGFWtoydI5R8B8gl2Qo6X1sL9G4AFRwYsX8mM=;
	b=t31DNNX988mCdAEnnj7OLRO1vnlzI7ebA2IxEzWf/rb63TrtpBBBBPPSGCPxJAhqD8BY
	 lsHEjs1fbmEsk/zzcA2pM7QJUqG4paluGhoILciEOu8J1qW9F+WK3e2I+f4Yg2sz2Dc38
	 LosYcQdCMaLogrWR/IPZvtOmfCQjXt3nS3+zZBWZyuHjlQxIbXFPop3yRwpHv7h6sTO82
	 19PfkOvpSyG4l+mJJgetaZmqU4q7cbITf7ymnalU+gjM4w1ofTqjUBQp1SXL64zhZcIiC
	 Gq/BWr0134+uDbWPyDowtocwi66NcjFaTBjjGB7769SWDMwoxIs8+WhEVUTxQPrU7/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 60FDA1F00936;
	Sat,  5 Dec 2026 01:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796433441;
	bh=NjnHOZJGFWtoydI5R8B8gl2Qo6X1sL9G4AFRwYsX8mM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gps4XcTVAP/Xqx/iuRi1uX0/OYD06AV9Q9uAkQiLyG8rtOD1lXMHfZ/KdT2iwsioZ
	 ppW5KgkDsDKLJyul7ORw6x7DAmu7RTFk3fYszweE+SvXkZCmiMY4ud2XRiUQklnaVW
	 DYH80mnGcUZrATbRkXRalxq4dTqIqEboYDMWNTqWGVphjiJGXM9+RQTRNdoqkPEaJn
	 vDi1GtAVFkq6Jf9wBwG1M13rYKzYDB6L3YH8bej6z6XKXwopm2TA7KmPo8tfQ3Ukwq
	 5IXsShgpiBRsUjMBLjelOEq5tOEHfCImBy57zafFJBDG01YB3Rmmpn0J8+M/wUcfNh
	 9RZ5eBJD6HyAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6353500F8;
	Sat,  5 Dec 2026 01:17:19 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 09:17:14 +0800
Subject: [PATCH 1/2] kunit: tool: Create missing parent directories for
 build_dir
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
Message-Id: <20261205-patch-kunit-build-dir-v1-1-52d42f301f40@gmail.com>
References: <20261205-patch-kunit-build-dir-v1-0-52d42f301f40@gmail.com>
In-Reply-To: <20261205-patch-kunit-build-dir-v1-0-52d42f301f40@gmail.com>
To: Brendan Higgins <brendan.higgins@linux.dev>, 
 David Gow <david@davidgow.net>
Cc: Rae Moar <raemoar63@gmail.com>, Shuah Khan <skhan@linuxfoundation.org>, 
 Ryota Sakamoto <sakamo.ryota@gmail.com>, linux-kselftest@vger.kernel.org, 
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796433438; l=5833;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=2a1ljM4JsujP+53SPbrrARG4KthCh4GZcsripmDcmwE=;
 b=xiCc5fwIvFEY78eyQbuyyUMKgiRmNHPYcP3k6xiQ42U0iLAbd0Xa6iH2kp/qgUtzPvS1PDlxN
 m+7hig7lcaxBaEaGr3R/ClJW8W8IQ/Bw2aFb6j4HRY+QB44qibBeDNS
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

run_handler(), config_handler(), and LinuxSourceTree.build_config() use
os.mkdir() to create build_dir, which fails with FileNotFoundError when
any parent directory does not yet exist. This breaks nested --build_dir
paths (such as --build_dir=out/arm64) as well as KBUILD_OUTPUT when the
target directory has not been created yet, because kunit.py appends
.kunit to KBUILD_OUTPUT.

Replace the os.path.exists() check and os.mkdir() call with
os.makedirs(..., exist_ok=True) in run_handler(), config_handler(), and
LinuxSourceTree.build_config() so missing parent directories are created
automatically.

Update test_run_builddir_from_env to use a non-existent temporary
KBUILD_OUTPUT directory instead of /tmp, and add unit tests for nested
build_dir creation in KUnitMainTest and LinuxSourceTreeTest.

Fixes: 6ebf5866f2e8 ("kunit: tool: add Python wrappers for running KUnit tests")
Fixes: 5c7a4741431b ("kunit: respect KBUILD_OUTPUT env variable by default")
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 tools/testing/kunit/kunit.py           |  8 +++-----
 tools/testing/kunit/kunit_kernel.py    |  4 ++--
 tools/testing/kunit/kunit_tool_test.py | 35 +++++++++++++++++++++++++++++++---
 3 files changed, 37 insertions(+), 10 deletions(-)

diff --git a/tools/testing/kunit/kunit.py b/tools/testing/kunit/kunit.py
index 6db09144d7cf..5070a831e4e8 100755
--- a/tools/testing/kunit/kunit.py
+++ b/tools/testing/kunit/kunit.py
@@ -523,8 +523,7 @@ def tree_from_args(cli_args: argparse.Namespace) -> kunit_kernel.LinuxSourceTree
 
 
 def run_handler(cli_args: argparse.Namespace) -> None:
-	if not os.path.exists(cli_args.build_dir):
-		os.mkdir(cli_args.build_dir)
+	os.makedirs(cli_args.build_dir, exist_ok=True)
 
 	linux = tree_from_args(cli_args)
 	request = KunitRequest(build_dir=cli_args.build_dir,
@@ -550,9 +549,8 @@ def run_handler(cli_args: argparse.Namespace) -> None:
 
 
 def config_handler(cli_args: argparse.Namespace) -> None:
-	if cli_args.build_dir and (
-			not os.path.exists(cli_args.build_dir)):
-		os.mkdir(cli_args.build_dir)
+	if cli_args.build_dir:
+		os.makedirs(cli_args.build_dir, exist_ok=True)
 
 	linux = tree_from_args(cli_args)
 	request = KunitConfigRequest(build_dir=cli_args.build_dir,
diff --git a/tools/testing/kunit/kunit_kernel.py b/tools/testing/kunit/kunit_kernel.py
index 58557c47d85f..5294786442fe 100644
--- a/tools/testing/kunit/kunit_kernel.py
+++ b/tools/testing/kunit/kunit_kernel.py
@@ -295,8 +295,8 @@ class LinuxSourceTree:
 
 	def build_config(self, build_dir: str, make_options: Optional[List[str]]) -> bool:
 		kconfig_path = get_kconfig_path(build_dir)
-		if build_dir and not os.path.exists(build_dir):
-			os.mkdir(build_dir)
+		if build_dir:
+			os.makedirs(build_dir, exist_ok=True)
 		try:
 			self._kconfig = self._ops.make_arch_config(self._kconfig)
 			self._kconfig.write_to_file(kconfig_path)
diff --git a/tools/testing/kunit/kunit_tool_test.py b/tools/testing/kunit/kunit_tool_test.py
index 11b8f6dc88ae..95809cdec7d2 100755
--- a/tools/testing/kunit/kunit_tool_test.py
+++ b/tools/testing/kunit/kunit_tool_test.py
@@ -647,6 +647,18 @@ class LinuxSourceTreeTest(unittest.TestCase):
 			self.assertTrue(tree.build_reconfig(build_dir, make_options=[]))
 			mock_build_config.assert_called_once_with(build_dir, [])
 
+	def test_build_config_creates_nested_builddir(self):
+		with tempfile.TemporaryDirectory('') as tmpdir:
+			build_dir = os.path.join(tmpdir, 'nested', 'arm64')
+			tree = kunit_kernel.LinuxSourceTree(build_dir, kunitconfig_paths=[os.devnull])
+			tree._ops = kunit_kernel.LinuxSourceTreeOperations('none', None)
+			with mock.patch.object(tree._ops, 'make_olddefconfig') as mock_olddefconfig:
+				self.assertTrue(tree.build_config(build_dir, make_options=[]))
+				mock_olddefconfig.assert_called_once_with(build_dir, [])
+			self.assertTrue(os.path.isdir(build_dir))
+			self.assertTrue(os.path.isfile(kunit_kernel.get_kconfig_path(build_dir)))
+			self.assertTrue(os.path.isfile(kunit_kernel.get_old_kunitconfig_path(build_dir)))
+
 	# TODO: add more test cases.
 
 
@@ -870,15 +882,32 @@ class KUnitMainTest(unittest.TestCase):
 			args=None, build_dir=build_dir, filter_glob='', filter='', filter_action=None, timeout=300)
 		self.print_mock.assert_any_call(StrContains('Testing complete.'))
 
-	@mock.patch.dict(os.environ, {'KBUILD_OUTPUT': '/tmp'})
 	def test_run_builddir_from_env(self):
-		build_dir = '/tmp/.kunit'
-		kunit.main(['run'])
+		with tempfile.TemporaryDirectory() as tmpdir:
+			output = os.path.join(tmpdir, 'build')
+			build_dir = os.path.join(output, '.kunit')
+			with mock.patch.dict(os.environ, {'KBUILD_OUTPUT': output}):
+				kunit.main(['run'])
+			self.assertTrue(os.path.isdir(build_dir))
 		self.assertEqual(self.linux_source_mock.build_reconfig.call_count, 1)
 		self.linux_source_mock.run_kernel.assert_called_once_with(
 			args=None, build_dir=build_dir, filter_glob='', filter='', filter_action=None, timeout=300)
 		self.print_mock.assert_any_call(StrContains('Testing complete.'))
 
+	def test_commands_create_nested_builddir(self):
+		def init_linux(build_dir, **kwargs):
+			self.assertTrue(os.path.isdir(build_dir))
+			return self.linux_source_mock
+
+		self.mock_linux_init.side_effect = init_linux
+		with tempfile.TemporaryDirectory() as tmpdir:
+			for command in ('config', 'run'):
+				with self.subTest(command=command):
+					self.mock_linux_init.reset_mock()
+					build_dir = os.path.join(tmpdir, command, 'arm64')
+					kunit.main([command, '--build_dir', build_dir])
+					self.mock_linux_init.assert_called_once()
+
 	@mock.patch.dict(os.environ, {'KBUILD_OUTPUT': '/tmp'})
 	def test_run_builddir_override(self):
 		build_dir = '.kunit'

-- 
Git-157)


